From: "Andrew Dunham" <andrew@du.nham.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Review feedback: simplify and move things around, add syncthing-cli package
Date: Sun, 11 Feb 2018 08:58:33 +0000
Message-ID: <34831.patch.ee5bab9ff45b@nixpkgs.nixlore.dev>
In-Reply-To: <34831@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831/commits/ee5bab9ff45b371566e4bac7fe779ff5d1971460
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../syncthing/add-stcli-target.patch          | 17 +++++++
 .../networking/syncthing/default.nix          | 44 +++++++++++++------
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 48 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/applications/networking/syncthing/add-stcli-target.patch

diff --git a/pkgs/applications/networking/syncthing/add-stcli-target.patch b/pkgs/applications/networking/syncthing/add-stcli-target.patch
new file mode 100644
index 000000000000..58ac15253aed
--- /dev/null
+++ b/pkgs/applications/networking/syncthing/add-stcli-target.patch
@@ -0,0 +1,17 @@
+diff --git i/build.go w/build.go
+index 7d400d6f..1b5e1d25 100644
+--- i/build.go
++++ w/build.go
+@@ -175,6 +175,12 @@ var targets = map[string]target{
+ 			{src: "AUTHORS", dst: "deb/usr/share/doc/syncthing-relaypoolsrv/AUTHORS.txt", perm: 0644},
+ 		},
+ 	},
++	"stcli": {
++		name:        "stcli",
++		description: "Syncthing CLI",
++		buildPkg:    "github.com/syncthing/syncthing/cmd/stcli",
++		binaryName:  "stcli", // .exe will be added automatically for Windows builds
++	},
+ }
+ 
+ func init() {
diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index 4e80df856838..bd13202ee534 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -1,12 +1,10 @@
 { stdenv, lib, go, procps, removeReferencesTo, fetchFromGitHub }:
 
 let
-  common =
-    args@{ name, target, installPhase }:
-
+  common = { stname, target, installPhase, patches ? null}:
     stdenv.mkDerivation rec {
       version = "0.14.44";
-      name = "${args.name}-${version}";
+      name = "${stname}-${version}";
 
       src = fetchFromGitHub {
         owner  = "syncthing";
@@ -15,7 +13,10 @@ let
         sha256 = "1gdkx6lbzmdz2hqc9slbq41rwgkxmdisnj0iywx4mppmc2b4v6wh";
       };
 
-      buildInputs = [ go removeReferencesTo ];
+      inherit patches;
+
+      buildInputs = [ go ];
+      nativeBuildInputs = [ removeReferencesTo ];
 
       buildPhase = ''
         # Syncthing expects that it is checked out in $GOPATH, if that variable is
@@ -24,7 +25,7 @@ let
         env GOPATH= go run build.go -no-upgrade -version v${version} build ${target}
       '';
 
-      inherit (args) installPhase;
+      inherit installPhase;
 
       preFixup = ''
         find $out/bin -type f -exec remove-references-to -t ${go} '{}' '+'
@@ -34,19 +35,18 @@ let
         homepage = https://www.syncthing.net/;
         description = "Open Source Continuous File Synchronization";
         license = licenses.mpl20;
-        maintainers = with maintainers; [ pshendry joko peterhoeg ];
+        maintainers = with maintainers; [ pshendry joko peterhoeg andrew-d ];
         platforms = platforms.unix;
       };
     };
 
 in {
   syncthing = common {
-    name = "syncthing";
+    stname = "syncthing";
     target = "syncthing";
 
     installPhase = ''
-      mkdir -p $out/lib/systemd/{system,user}
-
+      mkdir -p $out/bin
       install -Dm755 syncthing $out/bin/syncthing
 
       # This installs man pages in the correct directory according to the suffix
@@ -59,6 +59,8 @@ in {
       done
 
     '' + lib.optionalString (stdenv.isLinux) ''
+      mkdir -p $out/lib/systemd/{system,user}
+
       substitute etc/linux-systemd/system/syncthing-resume.service \
                  $out/lib/systemd/system/syncthing-resume.service \
                  --replace /usr/bin/pkill ${procps}/bin/pkill
@@ -73,24 +75,38 @@ in {
     '';
   };
 
+  syncthing-cli = common {
+    stname = "syncthing-cli";
+
+    patches = [ ./add-stcli-target.patch ];
+    target = "stcli";
+
+    installPhase = ''
+      mkdir -p $out/bin
+      install -Dm755 stcli $out/bin/stcli
+    '';
+  };
+
   syncthing-discovery = common {
-    name = "syncthing-discovery";
+    stname = "syncthing-discovery";
     target = "stdiscosrv";
 
     installPhase = ''
+      mkdir -p $out/bin
       install -Dm755 stdiscosrv $out/bin/stdiscosrv
     '';
   };
 
   syncthing-relay = common {
-    name = "syncthing-relay";
+    stname = "syncthing-relay";
     target = "strelaysrv";
 
     installPhase = ''
-      mkdir -p $out/lib/systemd/system $out/bin
-
+      mkdir -p $out/bin
       install -Dm755 strelaysrv $out/bin/strelaysrv
     '' + lib.optionalString (stdenv.isLinux) ''
+      mkdir -p $out/lib/systemd/system
+
       substitute cmd/strelaysrv/etc/linux-systemd/strelaysrv.service \
                  $out/lib/systemd/system/strelaysrv.service \
                  --replace /usr/bin/strelaysrv $out/bin/strelaysrv
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 32ca054ad5a3..842e40a24f03 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17329,6 +17329,7 @@ with pkgs;
 
   inherit (callPackages ../applications/networking/syncthing { })
     syncthing
+    syncthing-cli
     syncthing-discovery
     syncthing-relay;
 
