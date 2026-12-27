From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] protobuf_{32,33,34,35,36}: fix flaky MapImplTest.RandomOrdering on ARM64
Date: Sun, 27 Dec 2026 15:08:46 +0000
Message-ID: <608088.patch.018d0dc84644@nixpkgs.nixlore.dev>
In-Reply-To: <608088@nixpkgs.nixlore.dev>
References: <608088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608088/commits/018d0dc846449dd11e87df5b56f4be15336020c7
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (GLM-5.3-Flash)
---
 .../libraries/protobuf/generic.nix            | 14 ++++++
 .../protobuf/map-hashing-no-crc32-36.patch    | 46 +++++++++++++++++++
 .../protobuf/map-hashing-no-crc32.patch       | 27 +++++++++++
 3 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/libraries/protobuf/map-hashing-no-crc32-36.patch
 create mode 100644 pkgs/development/libraries/protobuf/map-hashing-no-crc32.patch

diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index 8704d9b3ba42..50f14968bc7e 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -79,6 +79,20 @@ stdenv.mkDerivation (finalAttrs: {
         hash = "sha256-K7EjEVaVFIR7TQjaFoeNmdo6qn8RB4GF8aupdxrunp0=";
       })
     ]
+    ++ lib.optionals ((lib.versionAtLeast version "32") && (lib.versionOlder version "36")) [
+      # hash maps with absl::HashOf and a rotated salt instead of CRC32, whose
+      # iteration order is not random enough and makes MapImplTest.RandomOrdering
+      # fail (flaky) on platforms with CRC32 intrinsics, e.g. aarch64-darwin;
+      # fixed upstream in 37.0.  The now-unused Crc32/HasCrc32 helpers in port.h
+      # are left in place to keep the patch applicable to 32.x-35.x.
+      # https://github.com/protocolbuffers/protobuf/pull/28693
+      ./map-hashing-no-crc32.patch
+    ]
+    ++ lib.optionals ((lib.versionAtLeast version "36") && (lib.versionOlder version "37")) [
+      # same as above, adjusted context for 36.x
+      # https://github.com/protocolbuffers/protobuf/pull/28693
+      ./map-hashing-no-crc32-36.patch
+    ]
     ++ lib.optionals (lib.versions.major version == "29") [
       # fix temporary directory handling to avoid test failures on darwin
       # https://github.com/NixOS/nixpkgs/issues/464439
diff --git a/pkgs/development/libraries/protobuf/map-hashing-no-crc32-36.patch b/pkgs/development/libraries/protobuf/map-hashing-no-crc32-36.patch
new file mode 100644
index 000000000000..08b116fe2b26
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/map-hashing-no-crc32-36.patch
@@ -0,0 +1,46 @@
+From b067e70a049179152f68434600552b1b16d9c8c5 Mon Sep 17 00:00:00 2001
+From: Evan Brown <ezb@google.com>
+Date: Wed, 22 Jul 2026 12:34:34 -0700
+Subject: [PATCH] Rollback using CRC for hashing in proto map and use
+ absl::HashOf again.
+
+The performance win doesn't justify the complexity of maintaining a separate hash function.
+
+We also rotate the salt for more random iteration order (RandomOrdering tests didn't pass otherwise).
+
+PiperOrigin-RevId: 952270605
+---
+ src/google/protobuf/map.h  | 16 ++++++----------
+ src/google/protobuf/port.h | 19 -------------------
+ 1 file changed, 6 insertions(+), 10 deletions(-)
+
+diff --git a/src/google/protobuf/map.h b/src/google/protobuf/map.h
+index 3f10ee8b6f66b..fb5e33cbea87e 100644
+--- a/src/google/protobuf/map.h
++++ b/src/google/protobuf/map.h
+@@ -694,19 +694,15 @@ struct KeyNode : NodeBase {
+   decltype(auto) key() const { return ReadKey<Key>(GetVoidKey()); }
+ };
+ 
++// Note: salt has very low entropy from the allocator so rotate to get more
++// random iteration order.
+ inline map_index_t Hash(absl::string_view k, void* salt) {
+-  // Note: we could potentially also use CRC32-based hashing here.
+-  return absl::HashOf(k, salt);
++  const uintptr_t salt_int = reinterpret_cast<uintptr_t>(salt);
++  return absl::HashOf(k, absl::rotr(salt_int, k.size()));
+ }
+ inline map_index_t Hash(uint64_t k, void* salt) {
+-  if constexpr (!HasCrc32()) {
+-    return absl::HashOf(k, salt);
+-  } else {
+-    uintptr_t salt_int = reinterpret_cast<uintptr_t>(salt);
+-    // Note: Crc32(salt_int, k) causes the random iteration order test to fail
+-    // so we also rotate.
+-    return Crc32(salt_int, absl::rotr(k, salt_int & 0x3f));
+-  }
++  const uintptr_t salt_int = reinterpret_cast<uintptr_t>(salt);
++  return absl::HashOf(k, absl::rotr(salt_int, k));
+ }
+ 
+ // KeyMapBase is a chaining hash map.
diff --git a/pkgs/development/libraries/protobuf/map-hashing-no-crc32.patch b/pkgs/development/libraries/protobuf/map-hashing-no-crc32.patch
new file mode 100644
index 000000000000..0c59935e2876
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/map-hashing-no-crc32.patch
@@ -0,0 +1,27 @@
+diff --git a/src/google/protobuf/map.h b/src/google/protobuf/map.h
+index d755c73..8236d35 100644
+--- a/src/google/protobuf/map.h
++++ b/src/google/protobuf/map.h
+@@ -662,16 +662,15 @@ struct KeyNode : NodeBase {
+   decltype(auto) key() const { return ReadKey<Key>(GetVoidKey()); }
+ };
+ 
++// Note: salt has very low entropy from the allocator so rotate to get more
++// random iteration order.
+ inline map_index_t Hash(absl::string_view k, void* salt) {
+-  // Note: we could potentially also use CRC32-based hashing here.
+-  return absl::HashOf(k, salt);
++  const uintptr_t salt_int = reinterpret_cast<uintptr_t>(salt);
++  return absl::HashOf(k, absl::rotr(salt_int, k.size()));
+ }
+ inline map_index_t Hash(uint64_t k, void* salt) {
+-  if constexpr (!HasCrc32()) return absl::HashOf(k, salt);
+-  uintptr_t salt_int = reinterpret_cast<uintptr_t>(salt);
+-  // Note: Crc32(salt_int, k) causes the random iteration order test to fail so
+-  // we also rotate.
+-  return Crc32(salt_int, absl::rotr(k, salt_int & 0x3f));
++  const uintptr_t salt_int = reinterpret_cast<uintptr_t>(salt);
++  return absl::HashOf(k, absl::rotr(salt_int, k));
+ }
+ 
+ // KeyMapBase is a chaining hash map.
