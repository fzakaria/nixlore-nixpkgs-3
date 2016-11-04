From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/29] Remove Selenium Remote Control
Date: Fri, 04 Nov 2016 02:11:44 +0000
Message-ID: <20142.patch.ad43f28e0752@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/ad43f28e0752c65e9c9b81c85d803877e4745c84
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer builds and was a dodgy process anyways
---
 .../tools/selenium/remote-control/default.nix | 49 -------------------
 pkgs/top-level/all-packages.nix               |  5 --
 2 files changed, 54 deletions(-)
 delete mode 100644 pkgs/development/tools/selenium/remote-control/default.nix

diff --git a/pkgs/development/tools/selenium/remote-control/default.nix b/pkgs/development/tools/selenium/remote-control/default.nix
deleted file mode 100644
index fbe11ed2bc04..000000000000
--- a/pkgs/development/tools/selenium/remote-control/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ stdenv, fetchurl, jre }:
-
-# let version = "1.0-beta-2";
-let version = "1.0-SNAPSHOT-standalone";
-
-in stdenv.mkDerivation {
-    /*
-
-    Use this if there is another release..
-
-    name = "selenium-remote-control-${version}-dist";
-    src = fetchurl {
-      url = "http://release.seleniumhq.org/selenium-remote-control/${version}/selenium-remote-control-${version}-dist.zip";
-      sha256 = "0ciyfqvnv0117l2rhw9dclv85mcf3czpimvybj38v3syl7m7yk41";
-    };
-    buildInputs = [unzip];
-    phases = "unpackPhase buildPhase";
-    buildPhase = ''
-      mkdir -p $out/{bin,lib}
-      mv * $out/lib
-      bin="$out/bin/selenium-remote-control"
-      cat >> "$bin" << EOF
-      #!/bin/sh
-      exec ${jre}/bin/java -jar $out/lib/selenium-server-${version}/selenium-server.jar "\$@"
-      EOF
-      chmod +x "$bin" 
-    '';
-    */
-
-    # this snapshot version starts a firefox from a script file. It only issues a warning about it
-    # you still have to pass -DfirefoxDefaultPath=/home/marc/.nix-profile/bin/firefox or such..
-    name = "selenium-remote-control-${version}-dist";
-    # this dist file has been created using  mvn package  -Dmaven.test.skip=true based on svn rev 2450
-    src = fetchurl {
-      url = "http://mawercer.de/~nix/selenium-server-1.0-SNAPSHOT-standalone.jar";
-      sha256 = "1lqr72a3lmmww1psl19pzp91c9q1dm0314b7y7mz1gnfpwc49y38";
-    };
-    phases = "buildPhase";
-    buildPhase = ''
-      mkdir -p $out/{bin,lib}
-      cp $src $out/lib/
-      bin="$out/bin/selenium-remote-control"
-      cat >> "$bin" << EOF
-      #!/bin/sh
-      exec ${jre}/bin/java -jar "$out/lib/$(basename $src)" "\$@"
-      EOF
-      chmod +x "$bin" 
-    '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04aa5e01930e..405c2e7a1554 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6337,11 +6337,6 @@ in
 
   sauce-connect = callPackage ../development/tools/sauce-connect { };
 
-  # couldn't find the source yet
-  seleniumRCBin = callPackage ../development/tools/selenium/remote-control {
-    jre = jdk;
-  };
-
   selenium-server-standalone = callPackage ../development/tools/selenium/server { };
 
   selendroid = callPackage ../development/tools/selenium/selendroid { };
