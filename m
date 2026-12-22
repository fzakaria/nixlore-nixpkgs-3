From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.zig.fetchDeps: init
Date: Tue, 22 Dec 2026 03:36:18 +0000
Message-ID: <605835.patch.8a914d173190@nixpkgs.nixlore.dev>
In-Reply-To: <605835@nixpkgs.nixlore.dev>
References: <605835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605835/commits/8a914d173190a30d236682f66b25893279c1d3ec
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../compilers/zig/tests/fetcher.nix           | 67 +++++++++++++++++++
 pkgs/test/default.nix                         |  4 ++
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/compilers/zig/tests/fetcher.nix

diff --git a/pkgs/development/compilers/zig/tests/fetcher.nix b/pkgs/development/compilers/zig/tests/fetcher.nix
new file mode 100644
index 000000000000..8a21c8e7e900
--- /dev/null
+++ b/pkgs/development/compilers/zig/tests/fetcher.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  testers,
+  fetchFromCodeberg,
+  fetchFromGitHub,
+  fetchFromTangled,
+  zig_0_14,
+  zig_0_15,
+  zig_0_16,
+  zig_0_17,
+}:
+
+let
+  testFetchDeps = zig: testers.invalidateFetcherByDrvHash zig.fetchDeps;
+in
+
+lib.recurseIntoAttrs {
+  zig_0_14 = testFetchDeps zig_0_14 {
+    pname = "zls";
+    version = "0.14.0";
+    src = fetchFromGitHub {
+      owner = "zigtools";
+      repo = "zls";
+      tag = "0.14.0";
+      fetchSubmodules = true;
+      hash = "sha256-A5Mn+mfIefOsX+eNBRHrDVkqFDVrD3iXDNsUL4TPhKo=";
+    };
+    hash = "sha256-5ub+AA2PYuHrzPfouii/zfuFmQfn6mlMw4yOUDCw3zI=";
+  };
+
+  zig_0_15 = testFetchDeps zig_0_15 {
+    pname = "lsr";
+    version = "1.0.0-unstable-2026-05-25";
+    src = fetchFromTangled {
+      did = "did:plc:7sufqp5jkgsrtsit7gd5wpo2";
+      rev = "99d15e5be3301e14f35d1e88c3fd0b1b47f1d988";
+      hash = "sha256-9lBum5o9DI5HmkdjmueSbWuL9zfStSNMDOj28Jn917M=";
+    };
+    hash = "sha256-MehrWdJJof0XhABqLZ+teOeVOu/MfzvPsoQfQ0z6rp8=";
+  };
+
+  # fetchAll = true;
+  zig_0_16 = testFetchDeps zig_0_16 {
+    pname = "gameconf";
+    version = "1.0.0";
+    src = fetchFromCodeberg {
+      owner = "JeppeUseNixos";
+      repo = "gameconf";
+      tag = "v1.0.0";
+      hash = "sha256-6K4s1dy9+kcw1SfduCsxYByK7buXa6cVDX/Xu9Dhifs=";
+    };
+    fetchAll = true;
+    hash = "sha256-Rem8TXZz/UFgqqN8D+3SeTgBc5XFdhTIwpoVy+mJHOQ=";
+  };
+
+  zig_0_17 = testFetchDeps zig_0_17 {
+    pname = "ztags";
+    version = "1.0.3";
+    src = fetchFromCodeberg {
+      owner = "gpanders";
+      repo = "ztags";
+      tag = "v1.0.3";
+      hash = "sha256-HA42tqP7pPPkAXioz2xMW/02YY+w/9t8d6wYAIeAA+o=";
+    };
+    hash = "sha256-hq4l2fYQSdC98/uMsUOpPPGXJH6Y4uZ5ahlhtF6Sgtw=";
+  };
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index aa956b03fb2d..7e895880f51c 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -178,6 +178,10 @@ in
 
   go = recurseIntoAttrs (callPackage ../build-support/go/tests.nix { });
 
+  zig = recurseIntoAttrs {
+    fetchDeps = callPackage ../development/compilers/zig/tests/fetcher.nix { };
+  };
+
   lake = callPackage ../build-support/lake/test { };
 
   pkg-config = recurseIntoAttrs (callPackage ../top-level/pkg-config/tests.nix { });
