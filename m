From: "Thorsten Weber" <cpt.chaos83@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foldingathome: 6.02 -> 7.5.1
Date: Wed, 04 Mar 2020 22:23:11 +0000
Message-ID: <81768.patch.bd6630f52f16@nixpkgs.nixlore.dev>
In-Reply-To: <81768@nixpkgs.nixlore.dev>
References: <81768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81768/commits/bd6630f52f16c8e92b65d7443985a1199f1c9392
X-GitHub-Login: thorstenweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/misc/folding-at-home.nix | 20 +++++---
 pkgs/misc/foldingathome/default.nix           | 51 ++++++++++---------
 2 files changed, 39 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/services/misc/folding-at-home.nix b/nixos/modules/services/misc/folding-at-home.nix
index fd2ea3948f64..b0bfefe7d696 100644
--- a/nixos/modules/services/misc/folding-at-home.nix
+++ b/nixos/modules/services/misc/folding-at-home.nix
@@ -51,17 +51,21 @@ in {
     systemd.services.foldingathome = {
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      preStart = ''
+      preStart =
+      let
+        configXml = pkgs.writeText "config.xml" ''
+          <config>
+            <user value='${cfg.nickname}'/>
+            ${cfg.config}
+          </config>
+        '';
+      in
+      ''
         mkdir -m 0755 -p ${stateDir}
         chown ${fahUser} ${stateDir}
-        cp -f ${pkgs.writeText "client.cfg" cfg.config} ${stateDir}/client.cfg
+        cp -f ${configXml} ${stateDir}/config.xml
       '';
-      script = "${pkgs.su}/bin/su -s ${pkgs.runtimeShell} ${fahUser} -c 'cd ${stateDir}; ${pkgs.foldingathome}/bin/fah6'";
+      script = "${pkgs.su}/bin/su -s ${pkgs.runtimeShell} ${fahUser} -c 'cd ${stateDir}; ${pkgs.foldingathome}/bin/FAHClient'";
     };
-
-    services.foldingAtHome.config = ''
-        [settings]
-        username=${cfg.nickname}
-    '';
   };
 }
diff --git a/pkgs/misc/foldingathome/default.nix b/pkgs/misc/foldingathome/default.nix
index 1aae47e603b5..83004c37649e 100644
--- a/pkgs/misc/foldingathome/default.nix
+++ b/pkgs/misc/foldingathome/default.nix
@@ -1,36 +1,39 @@
-{stdenv, fetchurl}:
+{ stdenv, fetchurl, zlib, buildFHSUserEnv, ocl-icd }:
 
-stdenv.mkDerivation {
-  name = "folding-at-home-6.02";
+let
+  pkg = stdenv.mkDerivation rec {
+    pname = "folding-at-home";
+    version = "7.5.1";
 
-  src = fetchurl {
-    url = http://www.stanford.edu/group/pandegroup/folding/release/FAH6.02-Linux.tgz;
-    sha256 = "01nwi0lb4vv0xg4k04i2fbf5v5qgabl70jm5cgvw1ibgqjz03910";
-  };
+    src = fetchurl {
+      url = https://download.foldingathome.org/releases/public/release/fahclient/debian-stable-64bit/v7.5/fahclient_7.5.1_amd64.deb;
+      sha256 = "09kxsgs9csizcy3973pvcf9k7nipdjy9hnw1q5cp4ri8sdhp1r7g";
+    };
 
-  unpackPhase = "tar xvzf $src";
+    unpackPhase = "
+      ar x $src
+      tar xvf data.tar.xz
+    ";
 
-  # Otherwise it doesn't work at all, even ldd thinks it's not a dynamic executable
-  dontStrip = true;
+    installPhase = ''
+      cd usr/bin
+      BINFILES="FAHClient FAHCoreWrapper";
+      mkdir -p $out/bin
+      cp $BINFILES $out/bin
+    '';
+  };
 
-  # This program, to run with '-smp', wants to execute the program mpiexec
-  # as "./mpiexec", although it also expects to write the data files into "."
-  # I suggest, if someone wants to run it, in the data directory set a link
-  # to the store for 'mpiexec', so './mpiexec' will work. That link better
-  # be considered a gcroot.
-  installPhase = ''
-    BINFILES="fah6 mpiexec";
-    for a in $BINFILES; do
-      patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $a
-    done
-    mkdir -p $out/bin
-    cp $BINFILES $out/bin
-  '';
+in
 
+buildFHSUserEnv {
+  name = "FAHClient";
+  targetPkgs = ps: [pkg zlib ocl-icd];
+  runScript = "/bin/FAHClient";
   meta = {
     homepage = http://folding.stanford.edu/;
     description = "Folding@home distributed computing client";
     license = stdenv.lib.licenses.unfree;
-    platforms = [ "i686-linux" ];
+    platforms = [ "x86_64-linux" ];
   };
 }
+
