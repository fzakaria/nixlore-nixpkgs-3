From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidjson: backport fix for CVE-2026-151564
Date: Sat, 26 Dec 2026 10:33:17 +0000
Message-ID: <607586.patch.8edd0ba06f24@nixpkgs.nixlore.dev>
In-Reply-To: <607586@nixpkgs.nixlore.dev>
References: <607586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607586/commits/8edd0ba06f24a3dd3201b62eaef67412a58c7769
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e88496ef0e263f4fb932786694a15cae4c619749)
---
 .../ra/rapidjson/CVE-2026-151564.patch        | 22 +++++++++++++++++++
 pkgs/by-name/ra/rapidjson/package.nix         |  3 +++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ra/rapidjson/CVE-2026-151564.patch

diff --git a/pkgs/by-name/ra/rapidjson/CVE-2026-151564.patch b/pkgs/by-name/ra/rapidjson/CVE-2026-151564.patch
new file mode 100644
index 000000000000..16caa30455d0
--- /dev/null
+++ b/pkgs/by-name/ra/rapidjson/CVE-2026-151564.patch
@@ -0,0 +1,22 @@
+diff --git a/include/rapidjson/schema.h b/include/rapidjson/schema.h
+index f049285f4e..832028c4a9 100644
+--- a/include/rapidjson/schema.h
++++ b/include/rapidjson/schema.h
+@@ -361,7 +361,7 @@ class Hasher {
+     bool Key(const Ch* str, SizeType len, bool copy) { return String(str, len, copy); }
+     bool EndObject(SizeType memberCount) { 
+         uint64_t h = Hash(0, kObjectType);
+-        uint64_t* kv = stack_.template Pop<uint64_t>(memberCount * 2);
++        uint64_t* kv = stack_.template Pop<uint64_t>(static_cast<size_t>(memberCount) * 2);
+         for (SizeType i = 0; i < memberCount; i++)
+             // Issue #2205
+             // Hasing the key to avoid key=value cases with bug-prone zero-value hash
+@@ -3054,7 +3054,7 @@ class GenericSchemaValidator :
+     }
+ 
+     void AppendToken(const Ch* str, SizeType len) {
+-        documentStack_.template Reserve<Ch>(1 + len * 2); // worst case all characters are escaped as two characters
++        documentStack_.template Reserve<Ch>(1 + static_cast<size_t>(len) * 2); // worst case all characters are escaped as two characters
+         *documentStack_.template PushUnsafe<Ch>() = '/';
+         for (SizeType i = 0; i < len; i++) {
+             if (str[i] == '~') {
diff --git a/pkgs/by-name/ra/rapidjson/package.nix b/pkgs/by-name/ra/rapidjson/package.nix
index e39ef0c225af..09212d6a51a8 100644
--- a/pkgs/by-name/ra/rapidjson/package.nix
+++ b/pkgs/by-name/ra/rapidjson/package.nix
@@ -34,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     # disable tests which don't build on clang-19
     # https://github.com/Tencent/rapidjson/issues/2318
     ./char_traits-clang-19-errors.diff
+
+    # Upstream PR 2432 at 1e180061197dbeb8030104e5fbe8ef86664f99ce.
+    ./CVE-2026-151564.patch
   ];
 
   postPatch = ''
