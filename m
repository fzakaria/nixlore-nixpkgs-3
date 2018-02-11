From: "Andrew Dunham" <andrew@du.nham.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Review feedback: split into different derivations
Date: Sun, 11 Feb 2018 08:58:31 +0000
Message-ID: <34831.patch.d58588da1d6b@nixpkgs.nixlore.dev>
In-Reply-To: <34831@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831/commits/d58588da1d6b378f51839d03a5fd22fa5b33b920
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/syncthing/common.nix           | 35 +++++++++++++
 .../networking/syncthing/default.nix          | 49 +++----------------
 .../networking/syncthing/discovery.nix        | 17 +++++++
 .../networking/syncthing/relay.nix            | 23 +++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 5 files changed, 87 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/applications/networking/syncthing/common.nix
 create mode 100644 pkgs/applications/networking/syncthing/discovery.nix
 create mode 100644 pkgs/applications/networking/syncthing/relay.nix

diff --git a/pkgs/applications/networking/syncthing/common.nix b/pkgs/applications/networking/syncthing/common.nix
new file mode 100644
index 000000000000..94475d5882ea
--- /dev/null
+++ b/pkgs/applications/networking/syncthing/common.nix
@@ -0,0 +1,35 @@
+{ pkgs }:
+
+let
+  inherit (pkgs) lib fetchFromGitHub go removeReferencesTo;
+
+in rec {
+  version = "0.14.44";
+  src = fetchFromGitHub {
+    owner  = "syncthing";
+    repo   = "syncthing";
+    rev    = "v${version}";
+    sha256 = "1gdkx6lbzmdz2hqc9slbq41rwgkxmdisnj0iywx4mppmc2b4v6wh";
+  };
+
+  buildInputs = [ go removeReferencesTo ];
+
+  preFixup = ''
+    find $out/bin -type f -exec remove-references-to -t ${go} '{}' '+'
+  '';
+
+  meta = with lib; {
+    homepage = https://www.syncthing.net/;
+    description = "Open Source Continuous File Synchronization";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ pshendry joko peterhoeg ];
+    platforms = platforms.unix;
+  };
+
+  makeBuildPhase = target: ''
+    # Syncthing expects that it is checked out in $GOPATH, if that variable is
+    # set.  Since this isn't true when we're fetching source, we can explicitly
+    # unset it and force Syncthing to set up a temporary one for us.
+    env GOPATH= go run build.go -no-upgrade -version v${version} build ${target}
+  '';
+}
diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index 0a7b713a7ab3..7a931060d9ad 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -1,37 +1,20 @@
-{ stdenv, lib, fetchFromGitHub, go, procps, removeReferencesTo }:
+{ stdenv, lib, pkgs, go, procps, removeReferencesTo }:
 
-stdenv.mkDerivation rec {
-  version = "0.14.44";
-  name = "syncthing-${version}";
-
-  src = fetchFromGitHub {
-    owner  = "syncthing";
-    repo   = "syncthing";
-    rev    = "v${version}";
-    sha256 = "1gdkx6lbzmdz2hqc9slbq41rwgkxmdisnj0iywx4mppmc2b4v6wh";
+let
+  common = import ./common.nix {
+    inherit pkgs;
   };
 
-  outputs = [ "out" "server" ];
-
-  buildInputs = [ go removeReferencesTo ];
+in stdenv.mkDerivation rec {
+  inherit (common) version src buildInputs preFixup meta;
 
-  buildPhase = ''
-    # Syncthing expects that it is checked out in $GOPATH, if that variable is
-    # set.  Since this isn't true when we're fetching source, we can explicitly
-    # unset it and force Syncthing to set up a temporary one for us.
-    for bin in syncthing stdiscosrv strelaysrv; do
-      env GOPATH= go run build.go -no-upgrade -version v${version} build $bin
-    done
-  '';
+  name = "syncthing-${version}";
+  buildPhase = common.makeBuildPhase "syncthing";
 
   installPhase = ''
     mkdir -p $out/lib/systemd/{system,user}
-    mkdir -p $server/lib/systemd/system $server/bin
 
     install -Dm755 syncthing $out/bin/syncthing
-    for sbin in stdiscosrv strelaysrv; do
-      install -Dm755 $sbin $server/bin/$sbin
-    done
 
     # This installs man pages in the correct directory according to the suffix
     # on the filename
@@ -54,21 +37,5 @@ stdenv.mkDerivation rec {
     substitute etc/linux-systemd/user/syncthing.service \
                $out/lib/systemd/user/syncthing.service \
                --replace /usr/bin/syncthing $out/bin/syncthing
-
-    substitute cmd/strelaysrv/etc/linux-systemd/strelaysrv.service \
-               $server/lib/systemd/system/strelaysrv.service \
-               --replace /usr/bin/strelaysrv $server/bin/strelaysrv
-  '';
-
-  preFixup = ''
-    find $out/bin -type f -exec remove-references-to -t ${go} '{}' '+'
   '';
-
-  meta = with stdenv.lib; {
-    homepage = https://www.syncthing.net/;
-    description = "Open Source Continuous File Synchronization";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ pshendry joko peterhoeg ];
-    platforms = platforms.unix;
-  };
 }
diff --git a/pkgs/applications/networking/syncthing/discovery.nix b/pkgs/applications/networking/syncthing/discovery.nix
new file mode 100644
index 000000000000..04e707c50651
--- /dev/null
+++ b/pkgs/applications/networking/syncthing/discovery.nix
@@ -0,0 +1,17 @@
+{ stdenv, pkgs }:
+
+let
+  common = import ./common.nix {
+    inherit pkgs;
+  };
+
+in stdenv.mkDerivation rec {
+  inherit (common) version src buildInputs preFixup meta;
+
+  name = "syncthing-discovery-${version}";
+  buildPhase = common.makeBuildPhase "stdiscosrv";
+
+  installPhase = ''
+    install -Dm755 stdiscosrv $out/bin/stdiscosrv
+  '';
+}
diff --git a/pkgs/applications/networking/syncthing/relay.nix b/pkgs/applications/networking/syncthing/relay.nix
new file mode 100644
index 000000000000..4128568e6ed7
--- /dev/null
+++ b/pkgs/applications/networking/syncthing/relay.nix
@@ -0,0 +1,23 @@
+{ stdenv, lib, pkgs }:
+
+let
+  common = import ./common.nix {
+    inherit pkgs;
+  };
+
+in stdenv.mkDerivation rec {
+  inherit (common) version src buildInputs preFixup meta;
+
+  name = "syncthing-relay-${version}";
+  buildPhase = common.makeBuildPhase "strelaysrv";
+
+  installPhase = ''
+    mkdir -p $out/lib/systemd/system $out/bin
+
+    install -Dm755 strelaysrv $out/bin/strelaysrv
+  '' + lib.optionalString (stdenv.isLinux) ''
+    substitute cmd/strelaysrv/etc/linux-systemd/strelaysrv.service \
+               $out/lib/systemd/system/strelaysrv.service \
+               --replace /usr/bin/strelaysrv $out/bin/strelaysrv
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6eea7d6d0dbe..320aa5745be9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17329,10 +17329,14 @@ with pkgs;
 
   syncthing = callPackage ../applications/networking/syncthing { };
 
+  syncthing-discovery = callPackage ../applications/networking/syncthing/discovery.nix { };
+
   syncthing-gtk = python2Packages.callPackage ../applications/networking/syncthing-gtk { };
 
   syncthing-inotify = callPackage ../applications/networking/syncthing/inotify.nix { };
 
+  syncthing-relay = callPackage ../applications/networking/syncthing/relay.nix { };
+
   syncthing-tray = callPackage ../applications/misc/syncthing-tray { };
 
   # linux only by now
