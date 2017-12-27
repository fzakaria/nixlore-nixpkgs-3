From: "John Mercier" <moaxcp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbake: init at 2.5.1
Date: Wed, 27 Dec 2017 04:28:19 +0000
Message-ID: <33101.patch.2740ce877b35@nixpkgs.nixlore.dev>
In-Reply-To: <33101@nixpkgs.nixlore.dev>
References: <33101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33101/commits/2740ce877b35331ca958fe5f5c453fc239569071
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                      |  1 +
 pkgs/development/tools/jbake/default.nix | 27 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 3 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/tools/jbake/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index d584645a72c9..991daf9dd6b7 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -432,6 +432,7 @@
   mjanczyk = "Marcin Janczyk <m@dragonvr.pl>";
   mjp = "Mike Playle <mike@mythik.co.uk>"; # github = "MikePlayle";
   mlieberman85 = "Michael Lieberman <mlieberman85@gmail.com>";
+  moaxcp = "John Mercier <moaxcp@gmail.com>";
   modulistic = "Pablo Costa <modulistic@gmail.com>";
   mog = "Matthew O'Gorman <mog-lists@rldn.net>";
   montag451 = "montag451 <montag451@laposte.net>";
diff --git a/pkgs/development/tools/jbake/default.nix b/pkgs/development/tools/jbake/default.nix
new file mode 100644
index 000000000000..5bc649ece86d
--- /dev/null
+++ b/pkgs/development/tools/jbake/default.nix
@@ -0,0 +1,27 @@
+{stdenv, fetchurl, unzip, jre, ...}:
+
+stdenv.mkDerivation rec {
+    version = "2.5.1";
+    name = "jbake-${version}";
+    src = fetchurl {
+        url = "http://jbake.org/files/jbake-${version}-bin.zip";
+        sha256="1r46y84q5x915055hx2vxydaqng3cz0clwz0yhwapgmi4sliygjd";
+    };
+
+    buildInputs = [ unzip jre ];
+
+    unpackPhase = "unzip ${src}";
+
+    installPhase = ''
+        substituteInPlace $name/bin/jbake --replace "java" "${jre}/bin/java" 
+        mkdir -p $out
+        cp -r $name/* $out
+    '';
+
+    meta = with stdenv; {
+        description = "JBake is a Java based, open source, static site/blog generator for developers & designers";
+        homepage = "http://jbake.org/";
+        license = lib.licenses.mit;
+        maintainers = with lib.maintainers; [moaxcp];
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc415f624c85..9e227045795d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7504,6 +7504,8 @@ with pkgs;
 
   jamomacore = callPackage ../development/libraries/audio/jamomacore { };
 
+  jbake = callPackage ../development/tools/jbake { };
+
   jikespg = callPackage ../development/tools/parsing/jikespg { };
 
   jenkins = callPackage ../development/tools/continuous-integration/jenkins { };
