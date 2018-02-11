From: "Andrew Dunham" <andrew@du.nham.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Review feedback: keep common config in a single file
Date: Sun, 11 Feb 2018 08:58:32 +0000
Message-ID: <34831.patch.c79dd9b265a8@nixpkgs.nixlore.dev>
In-Reply-To: <34831@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831/commits/c79dd9b265a889562061ad106357f91a1bb0583d
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/syncthing/common.nix           |  35 ------
 .../networking/syncthing/default.nix          | 118 +++++++++++++-----
 .../networking/syncthing/discovery.nix        |  17 ---
 .../networking/syncthing/relay.nix            |  23 ----
 pkgs/top-level/all-packages.nix               |   9 +-
 5 files changed, 92 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/applications/networking/syncthing/common.nix
 delete mode 100644 pkgs/applications/networking/syncthing/discovery.nix
 delete mode 100644 pkgs/applications/networking/syncthing/relay.nix

diff --git a/pkgs/applications/networking/syncthing/common.nix b/pkgs/applications/networking/syncthing/common.nix
deleted file mode 100644
index 94475d5882ea..000000000000
--- a/pkgs/applications/networking/syncthing/common.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ pkgs }:
-
-let
-  inherit (pkgs) lib fetchFromGitHub go removeReferencesTo;
-
-in rec {
-  version = "0.14.44";
-  src = fetchFromGitHub {
-    owner  = "syncthing";
-    repo   = "syncthing";
-    rev    = "v${version}";
-    sha256 = "1gdkx6lbzmdz2hqc9slbq41rwgkxmdisnj0iywx4mppmc2b4v6wh";
-  };
-
-  buildInputs = [ go removeReferencesTo ];
-
-  preFixup = ''
-    find $out/bin -type f -exec remove-references-to -t ${go} '{}' '+'
-  '';
-
-  meta = with lib; {
-    homepage = https://www.syncthing.net/;
-    description = "Open Source Continuous File Synchronization";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ pshendry joko peterhoeg ];
-    platforms = platforms.unix;
-  };
-
-  makeBuildPhase = target: ''
-    # Syncthing expects that it is checked out in $GOPATH, if that variable is
-    # set.  Since this isn't true when we're fetching source, we can explicitly
-    # unset it and force Syncthing to set up a temporary one for us.
-    env GOPATH= go run build.go -no-upgrade -version v${version} build ${target}
-  '';
-}
diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index 7a931060d9ad..4e80df856838 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -1,41 +1,99 @@
-{ stdenv, lib, pkgs, go, procps, removeReferencesTo }:
+{ stdenv, lib, go, procps, removeReferencesTo, fetchFromGitHub }:
 
 let
-  common = import ./common.nix {
-    inherit pkgs;
-  };
+  common =
+    args@{ name, target, installPhase }:
+
+    stdenv.mkDerivation rec {
+      version = "0.14.44";
+      name = "${args.name}-${version}";
+
+      src = fetchFromGitHub {
+        owner  = "syncthing";
+        repo   = "syncthing";
+        rev    = "v${version}";
+        sha256 = "1gdkx6lbzmdz2hqc9slbq41rwgkxmdisnj0iywx4mppmc2b4v6wh";
+      };
+
+      buildInputs = [ go removeReferencesTo ];
 
-in stdenv.mkDerivation rec {
-  inherit (common) version src buildInputs preFixup meta;
+      buildPhase = ''
+        # Syncthing expects that it is checked out in $GOPATH, if that variable is
+        # set.  Since this isn't true when we're fetching source, we can explicitly
+        # unset it and force Syncthing to set up a temporary one for us.
+        env GOPATH= go run build.go -no-upgrade -version v${version} build ${target}
+      '';
 
-  name = "syncthing-${version}";
-  buildPhase = common.makeBuildPhase "syncthing";
+      inherit (args) installPhase;
 
-  installPhase = ''
-    mkdir -p $out/lib/systemd/{system,user}
+      preFixup = ''
+        find $out/bin -type f -exec remove-references-to -t ${go} '{}' '+'
+      '';
 
-    install -Dm755 syncthing $out/bin/syncthing
+      meta = with lib; {
+        homepage = https://www.syncthing.net/;
+        description = "Open Source Continuous File Synchronization";
+        license = licenses.mpl20;
+        maintainers = with maintainers; [ pshendry joko peterhoeg ];
+        platforms = platforms.unix;
+      };
+    };
 
-    # This installs man pages in the correct directory according to the suffix
-    # on the filename
-    for mf in man/*.[1-9]; do
-      mantype="$(echo "$mf" | awk -F"." '{print $NF}')"
-      mandir="$out/share/man/man$mantype"
-      mkdir -p "$mandir"
-      install -Dm644 "$mf" "$mandir/$(basename "$mf")"
-    done
+in {
+  syncthing = common {
+    name = "syncthing";
+    target = "syncthing";
 
-  '' + lib.optionalString (stdenv.isLinux) ''
-    substitute etc/linux-systemd/system/syncthing-resume.service \
-               $out/lib/systemd/system/syncthing-resume.service \
-               --replace /usr/bin/pkill ${procps}/bin/pkill
+    installPhase = ''
+      mkdir -p $out/lib/systemd/{system,user}
 
-    substitute etc/linux-systemd/system/syncthing@.service \
-               $out/lib/systemd/system/syncthing@.service \
-               --replace /usr/bin/syncthing $out/bin/syncthing
+      install -Dm755 syncthing $out/bin/syncthing
 
-    substitute etc/linux-systemd/user/syncthing.service \
-               $out/lib/systemd/user/syncthing.service \
-               --replace /usr/bin/syncthing $out/bin/syncthing
-  '';
+      # This installs man pages in the correct directory according to the suffix
+      # on the filename
+      for mf in man/*.[1-9]; do
+        mantype="$(echo "$mf" | awk -F"." '{print $NF}')"
+        mandir="$out/share/man/man$mantype"
+        mkdir -p "$mandir"
+        install -Dm644 "$mf" "$mandir/$(basename "$mf")"
+      done
+
+    '' + lib.optionalString (stdenv.isLinux) ''
+      substitute etc/linux-systemd/system/syncthing-resume.service \
+                 $out/lib/systemd/system/syncthing-resume.service \
+                 --replace /usr/bin/pkill ${procps}/bin/pkill
+
+      substitute etc/linux-systemd/system/syncthing@.service \
+                 $out/lib/systemd/system/syncthing@.service \
+                 --replace /usr/bin/syncthing $out/bin/syncthing
+
+      substitute etc/linux-systemd/user/syncthing.service \
+                 $out/lib/systemd/user/syncthing.service \
+                 --replace /usr/bin/syncthing $out/bin/syncthing
+    '';
+  };
+
+  syncthing-discovery = common {
+    name = "syncthing-discovery";
+    target = "stdiscosrv";
+
+    installPhase = ''
+      install -Dm755 stdiscosrv $out/bin/stdiscosrv
+    '';
+  };
+
+  syncthing-relay = common {
+    name = "syncthing-relay";
+    target = "strelaysrv";
+
+    installPhase = ''
+      mkdir -p $out/lib/systemd/system $out/bin
+
+      install -Dm755 strelaysrv $out/bin/strelaysrv
+    '' + lib.optionalString (stdenv.isLinux) ''
+      substitute cmd/strelaysrv/etc/linux-systemd/strelaysrv.service \
+                 $out/lib/systemd/system/strelaysrv.service \
+                 --replace /usr/bin/strelaysrv $out/bin/strelaysrv
+    '';
+  };
 }
diff --git a/pkgs/applications/networking/syncthing/discovery.nix b/pkgs/applications/networking/syncthing/discovery.nix
deleted file mode 100644
index 04e707c50651..000000000000
--- a/pkgs/applications/networking/syncthing/discovery.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ stdenv, pkgs }:
-
-let
-  common = import ./common.nix {
-    inherit pkgs;
-  };
-
-in stdenv.mkDerivation rec {
-  inherit (common) version src buildInputs preFixup meta;
-
-  name = "syncthing-discovery-${version}";
-  buildPhase = common.makeBuildPhase "stdiscosrv";
-
-  installPhase = ''
-    install -Dm755 stdiscosrv $out/bin/stdiscosrv
-  '';
-}
diff --git a/pkgs/applications/networking/syncthing/relay.nix b/pkgs/applications/networking/syncthing/relay.nix
deleted file mode 100644
index 4128568e6ed7..000000000000
--- a/pkgs/applications/networking/syncthing/relay.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ stdenv, lib, pkgs }:
-
-let
-  common = import ./common.nix {
-    inherit pkgs;
-  };
-
-in stdenv.mkDerivation rec {
-  inherit (common) version src buildInputs preFixup meta;
-
-  name = "syncthing-relay-${version}";
-  buildPhase = common.makeBuildPhase "strelaysrv";
-
-  installPhase = ''
-    mkdir -p $out/lib/systemd/system $out/bin
-
-    install -Dm755 strelaysrv $out/bin/strelaysrv
-  '' + lib.optionalString (stdenv.isLinux) ''
-    substitute cmd/strelaysrv/etc/linux-systemd/strelaysrv.service \
-               $out/lib/systemd/system/strelaysrv.service \
-               --replace /usr/bin/strelaysrv $out/bin/strelaysrv
-  '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 320aa5745be9..32ca054ad5a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17327,16 +17327,15 @@ with pkgs;
 
   syncplay = callPackage ../applications/networking/syncplay { };
 
-  syncthing = callPackage ../applications/networking/syncthing { };
-
-  syncthing-discovery = callPackage ../applications/networking/syncthing/discovery.nix { };
+  inherit (callPackages ../applications/networking/syncthing { })
+    syncthing
+    syncthing-discovery
+    syncthing-relay;
 
   syncthing-gtk = python2Packages.callPackage ../applications/networking/syncthing-gtk { };
 
   syncthing-inotify = callPackage ../applications/networking/syncthing/inotify.nix { };
 
-  syncthing-relay = callPackage ../applications/networking/syncthing/relay.nix { };
-
   syncthing-tray = callPackage ../applications/misc/syncthing-tray { };
 
   # linux only by now
