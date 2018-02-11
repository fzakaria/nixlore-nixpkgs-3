From: "Andrew Dunham" <andrew@du.nham.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Review feedback: reduce duplication with a postInstall hook
Date: Sun, 11 Feb 2018 08:58:36 +0000
Message-ID: <34831.patch.7eaf44ecd90d@nixpkgs.nixlore.dev>
In-Reply-To: <34831@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831/commits/7eaf44ecd90d1d35018dfdb3758c3a1c79df1167
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/syncthing/default.nix          | 26 +++++++------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index e1f0a97eda2d..64c0b31a2a4d 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, go, procps, removeReferencesTo, fetchFromGitHub }:
 
 let
-  common = { stname, target, installPhase, patches ? [] }:
+  common = { stname, target, patches ? [], postInstall ? "" }:
     stdenv.mkDerivation rec {
       version = "0.14.44";
       name = "${stname}-${version}";
@@ -25,7 +25,12 @@ let
         env GOPATH= BUILD_USER=nix BUILD_HOST=nix go run build.go -no-upgrade -version v${version} build ${target}
       '';
 
-      inherit installPhase;
+      installPhase = ''
+        install -Dm755 ${target} $out/bin/${target}
+        runHook postInstall
+      '';
+
+      inherit postInstall;
 
       preFixup = ''
         find $out/bin -type f -exec remove-references-to -t ${go} '{}' '+'
@@ -45,15 +50,12 @@ in {
     stname = "syncthing";
     target = "syncthing";
 
-    installPhase = ''
-      install -Dm755 syncthing $out/bin/syncthing
-
+    postInstall = ''
       # This installs man pages in the correct directory according to the suffix
       # on the filename
       for mf in man/*.[1-9]; do
         mantype="$(echo "$mf" | awk -F"." '{print $NF}')"
         mandir="$out/share/man/man$mantype"
-        mkdir -p "$mandir"
         install -Dm644 "$mf" "$mandir/$(basename "$mf")"
       done
 
@@ -79,28 +81,18 @@ in {
 
     patches = [ ./add-stcli-target.patch ];
     target = "stcli";
-
-    installPhase = ''
-      install -Dm755 stcli $out/bin/stcli
-    '';
   };
 
   syncthing-discovery = common {
     stname = "syncthing-discovery";
     target = "stdiscosrv";
-
-    installPhase = ''
-      install -Dm755 stdiscosrv $out/bin/stdiscosrv
-    '';
   };
 
   syncthing-relay = common {
     stname = "syncthing-relay";
     target = "strelaysrv";
 
-    installPhase = ''
-      install -Dm755 strelaysrv $out/bin/strelaysrv
-    '' + lib.optionalString (stdenv.isLinux) ''
+    postInstall = lib.optionalString (stdenv.isLinux) ''
       mkdir -p $out/lib/systemd/system
 
       substitute cmd/strelaysrv/etc/linux-systemd/strelaysrv.service \
