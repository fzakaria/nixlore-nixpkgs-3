From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tang: 15 -> 16
Date: Sat, 31 Oct 2026 10:21:07 +0000
Message-ID: <581328.patch.8382bae979ce@nixpkgs.nixlore.dev>
In-Reply-To: <581328@nixpkgs.nixlore.dev>
References: <581328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581328/commits/8382bae979ceb99f7526b3116402de7d9c097676
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Qwen-3.8-flash
---
 .../ta/tang/meson-no-dirs-on-native.patch     | 19 ++++++++++
 pkgs/by-name/ta/tang/package.nix              | 36 +++++++++++--------
 2 files changed, 41 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/ta/tang/meson-no-dirs-on-native.patch

diff --git a/pkgs/by-name/ta/tang/meson-no-dirs-on-native.patch b/pkgs/by-name/ta/tang/meson-no-dirs-on-native.patch
new file mode 100644
index 000000000000..1f5d5cd28087
--- /dev/null
+++ b/pkgs/by-name/ta/tang/meson-no-dirs-on-native.patch
@@ -0,0 +1,19 @@
+When `dirs` is passed to find_library(), meson skips the plain `-l` probe
+(the only search that goes through the cc-wrapper, and thus sees the -L
+flags in NIX_LDFLAGS) and only searches the given directories plus the
+compiler's built-in library paths. On native builds the external `lib_dir`
+property is just its /usr/local/lib default, which never contains llhttp
+(or http-parser) in Nix. Call find_library() without `dirs` on non-freebsd
+systems, like tang v15 did, so wrapper-supplied library paths are honoured.
+
+--- a/meson.build
++++ b/meson.build
+@@ -92,7 +92,7 @@
+ if host_machine.system() == 'freebsd'
+   http_parser = compiler.find_library(http_lib, dirs : '/usr/local/lib')
+ else
+-  http_parser = compiler.find_library(http_lib, dirs: [lib_dir])
++  http_parser = compiler.find_library(http_lib)
+ endif
+ 
+ licenses = ['COPYING']
diff --git a/pkgs/by-name/ta/tang/package.nix b/pkgs/by-name/ta/tang/package.nix
index ea299222ace4..bfd11cdd7b74 100644
--- a/pkgs/by-name/ta/tang/package.nix
+++ b/pkgs/by-name/ta/tang/package.nix
@@ -1,45 +1,48 @@
 {
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
   asciidoc,
+  fetchFromGitHub,
+  gitUpdater,
   jansson,
   jose,
-  http-parser,
-  systemdLibs,
+  lib,
+  llhttp,
+  makeWrapper,
   meson,
   ninja,
-  makeWrapper,
-  testers,
-  tang,
-  gitUpdater,
   nixosTests,
+  pkg-config,
+  stdenv,
+  systemdLibs,
+  tang,
+  testers,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tang";
-  version = "15";
+  version = "16";
 
   src = fetchFromGitHub {
     owner = "latchset";
     repo = "tang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nlC2hdNzQZrfirjS2gX4oFp2OD1OdxmLsN03hfxD3ug=";
+    hash = "sha256-YpRoJ6G7Dj7arHwBrfCkroRd2nz/0ItzFmZPFQKjiYo=";
   };
 
+  patches = [ ./meson-no-dirs-on-native.patch ];
+
   nativeBuildInputs = [
     asciidoc
+    makeWrapper
     meson
     ninja
     pkg-config
-    makeWrapper
   ];
 
   buildInputs = [
     jansson
     jose
-    http-parser
+    llhttp
     systemdLibs
   ];
 
@@ -54,6 +57,10 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram $out/libexec/tangd-rotate-keys --prefix PATH ":" ${lib.makeBinPath [ jose ]}
   '';
 
+  versionCheckProgram = "${placeholder "out"}/libexec/tangd";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru = {
     tests = {
       inherit (nixosTests) tang;
@@ -73,5 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ fpletz ];
     license = lib.licenses.gpl3Plus;
     mainProgram = "tangd";
+    platforms = lib.platforms.linux;
   };
 })
