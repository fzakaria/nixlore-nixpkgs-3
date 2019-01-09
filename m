From: "Ding Xiang Fei" <6884440+dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] Separate concourse and fly (#11)
Date: Wed, 09 Jan 2019 06:50:01 +0000
Message-ID: <53690.patch.996c3509d73a@nixpkgs.nixlore.dev>
In-Reply-To: <53690@nixpkgs.nixlore.dev>
References: <53690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53690/commits/996c3509d73a4f940e9380ef6b6d50b25d957919
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* separate concourse and fly

* move preBuild commands out of buildConcourse

* different names for different derivations
---
 .../concourse/default.nix                     | 69 +++++++++++--------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 43 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/concourse/default.nix b/pkgs/development/tools/continuous-integration/concourse/default.nix
index 624fa2f00f18..08ef9b23fa63 100644
--- a/pkgs/development/tools/continuous-integration/concourse/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/default.nix
@@ -29,35 +29,50 @@ let
   mkResourcesDir = callPackage ./assets/resources/make-resource-dir.nix {};
 
   resourceDir = mkResourcesDir resources;
+
+  buildConcourse = { name, packages, platforms, passthru ? {}, preBuild ? "" }:
+    buildGoPackage rec {
+      inherit name;
+      goPackagePath = "github.com/concourse/concourse";
+      subPackages = packages;
+      goDeps = ./deps.nix;
+      nativeBuildInputs = [ go-packr ];
+      inherit src;
+
+      inherit passthru;
+
+      # TODO: Get Worker version
+      #-X github.com/concourse/atc/atccmd.WorkerVersion=${worker_version}
+      #-X main.WorkerVersion=${worker_version}
+      buildFlagsArray = ''
+        -ldflags=
+        -X github.com/concourse/concourse/fly/version.Version=${version}
+        -X main.Version=${version}
+        -X github.com/concourse/concourse/atc/atccmd.Version=${version}
+      '';
+
+      meta = {
+        inherit platforms;
+      };
+    };
 in
-buildGoPackage rec {
-  passthru = {
-    inherit resources main-asset mkResourcesDir resourceDir;
+{
+  concourse = buildConcourse {
+    name = "concourse-unstable";
+    passthru = {
+      inherit resources main-asset mkResourcesDir resourceDir;
+    };
+    packages = [ "bin/cmd/concourse" ];
+    platforms = stdenv.lib.platforms.linux;
+    preBuild =''
+      cp -R ${main-asset}/. go/src/github.com/concourse/concourse/web/
+      packr -i go/src/github.com/concourse
+    '';
   };
 
-  name = "concourse-unstable";
-  goPackagePath = "github.com/concourse/concourse";
-  subPackages = [ "bin/cmd/concourse" "fly"];
-  goDeps = ./deps.nix;
-  nativeBuildInputs = [ go-packr ];
-  inherit src;
-
-  preBuild = ''
-    cp -R ${main-asset}/. go/src/github.com/concourse/concourse/web/
-    packr -i go/src/github.com/concourse
-  '';
-
-  # TODO: Get Worker version
-  #-X github.com/concourse/atc/atccmd.WorkerVersion=${worker_version}
-  #-X main.WorkerVersion=${worker_version}
-  buildFlagsArray = ''
-    -ldflags=
-    -X github.com/concourse/concourse/fly/version.Version=${version}
-    -X main.Version=${version}
-    -X github.com/concourse/concourse/atc/atccmd.Version=${version}
-  '';
-
-  meta = {
-    platforms = stdenv.lib.platforms.linux;
+  fly = buildConcourse {
+    name = "fly-unstable";
+    packages = [ "fly" ];
+    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2886e71477cd..2eb473b7abf9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -126,7 +126,7 @@ with pkgs;
 
   corgi = callPackage ../development/tools/corgi { };
 
-  concourse = callPackage ../development/tools/continuous-integration/concourse { };
+  inherit (callPackage ../development/tools/continuous-integration/concourse { }) concourse fly;
 
   garden-runc = callPackage ../development/tools/continuous-integration/concourse/garden-runc { };
 
