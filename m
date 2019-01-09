From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/33] add metadata
Date: Wed, 09 Jan 2019 07:45:19 +0000
Message-ID: <53691.patch.be878d1e0251@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/be878d1e02512e93ce9e2055b6af7621e74002be
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                             | 5 +++++
 .../tools/continuous-integration/concourse/default.nix      | 2 ++
 .../concourse/garden-runc/default.nix                       | 6 ++++++
 .../concourse/garden-runc/grootfs/default.nix               | 3 ++-
 .../continuous-integration/concourse/garden-runc/init.nix   | 2 ++
 .../continuous-integration/concourse/garden-runc/nstar.nix  | 2 ++
 6 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 56d30fc066da..ae6bf22b97c4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1308,6 +1308,11 @@
     github = "dtzWill";
     name = "Will Dietz";
   };
+  dxf = {
+    email = "dingxiangfei2009@gmail.com";
+    github = "dingxiangfei2009";
+    name = "Ding Xiang Fei";
+  };
   dysinger = {
     email = "tim@dysinger.net";
     github = "dysinger";
diff --git a/pkgs/development/tools/continuous-integration/concourse/default.nix b/pkgs/development/tools/continuous-integration/concourse/default.nix
index 08ef9b23fa63..e2ad141f8652 100644
--- a/pkgs/development/tools/continuous-integration/concourse/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/default.nix
@@ -53,6 +53,8 @@ let
 
       meta = {
         inherit platforms;
+        license = stdenv.lib.licenses.asl20;
+        maintainers = with stdenv.lib.maintainers; [ edude03 dxf ];
       };
     };
 in
diff --git a/pkgs/development/tools/continuous-integration/concourse/garden-runc/default.nix b/pkgs/development/tools/continuous-integration/concourse/garden-runc/default.nix
index f650dcd74eb9..4b279a8635ae 100644
--- a/pkgs/development/tools/continuous-integration/concourse/garden-runc/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/garden-runc/default.nix
@@ -65,6 +65,12 @@ in
 runCommand "wrapped-garden-runc" {
   inherit extractDir;
   passthru = { inherit gdn; };
+
+  meta = {
+    platforms = stdenv.lib.platforms.linux;
+    license = stdenv.lib.licenses.asl20;
+    maintainers = with stdenv.lib.maintainers; [ edude03 dxf ];
+  };
 } ''
   mkdir -p $out/bin
   cat >$out/bin/gdn <<EOF
diff --git a/pkgs/development/tools/continuous-integration/concourse/garden-runc/grootfs/default.nix b/pkgs/development/tools/continuous-integration/concourse/garden-runc/grootfs/default.nix
index 5049e4e15342..8f61fdbebfd1 100644
--- a/pkgs/development/tools/continuous-integration/concourse/garden-runc/grootfs/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/garden-runc/grootfs/default.nix
@@ -16,8 +16,9 @@ buildGoPackage rec {
 
   goDeps = ./deps.nix;
 
-  # TODO: add metadata https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
   meta = {
     platforms = stdenv.lib.platforms.linux;
+    license = stdenv.lib.licenses.asl20;
+    maintainers = with stdenv.lib.maintainers; [ edude03 dxf ];
   };
 }
diff --git a/pkgs/development/tools/continuous-integration/concourse/garden-runc/init.nix b/pkgs/development/tools/continuous-integration/concourse/garden-runc/init.nix
index 8450ceef0c11..859f18a023a1 100644
--- a/pkgs/development/tools/continuous-integration/concourse/garden-runc/init.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/garden-runc/init.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation {
 
   meta = {
     platforms = stdenv.lib.platforms.linux;
+    license = stdenv.lib.licenses.asl20;
+    maintainers = with stdenv.lib.maintainers; [ edude03 dxf ];
   };
 
 }
diff --git a/pkgs/development/tools/continuous-integration/concourse/garden-runc/nstar.nix b/pkgs/development/tools/continuous-integration/concourse/garden-runc/nstar.nix
index 6dd999b92fc7..f2c1046f695d 100644
--- a/pkgs/development/tools/continuous-integration/concourse/garden-runc/nstar.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/garden-runc/nstar.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation {
 
   meta = {
     platforms = stdenv.lib.platforms.linux;
+    license = stdenv.lib.licenses.asl20;
+    maintainers = with stdenv.lib.maintainers; [ edude03 dxf ];
   };
 
 }
