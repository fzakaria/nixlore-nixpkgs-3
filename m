From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bionic{,-prebuilt}: migrate to by-name
Date: Sat, 19 Dec 2026 17:31:53 +0000
Message-ID: <604738.patch.e4fa7125b216@nixpkgs.nixlore.dev>
In-Reply-To: <604738@nixpkgs.nixlore.dev>
References: <604738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604738/commits/e4fa7125b216363e955339d84ddd55ebd2b2aa4d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bionic/package.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix    |  7 -------
 2 files changed, 11 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/bi/bionic/package.nix

diff --git a/pkgs/by-name/bi/bionic/package.nix b/pkgs/by-name/bi/bionic/package.nix
new file mode 100644
index 000000000000..19ef2f6cef31
--- /dev/null
+++ b/pkgs/by-name/bi/bionic/package.nix
@@ -0,0 +1,11 @@
+{
+  stdenv,
+  pkgs,
+  bionic-prebuilt,
+}:
+
+# TODO(@Ericson2314): Build bionic libc from source
+if stdenv.hostPlatform.useAndroidPrebuilt then
+  pkgs."androidndkPkgs_${stdenv.hostPlatform.androidNdkVersion}".libraries
+else
+  bionic-prebuilt
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 399c3cb87b32..32212ad5e05d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4890,13 +4890,6 @@ with pkgs;
 
   inherit (callPackages ../development/libraries/bashup-events { }) bashup-events32 bashup-events44;
 
-  # TODO(@Ericson2314): Build bionic libc from source
-  bionic =
-    if stdenv.hostPlatform.useAndroidPrebuilt then
-      pkgs."androidndkPkgs_${stdenv.hostPlatform.androidNdkVersion}".libraries
-    else
-      callPackage ../os-specific/linux/bionic-prebuilt { };
-
   inherit (callPackage ../development/libraries/boost { inherit (buildPackages) boost-build; })
     boost178
     boost179
