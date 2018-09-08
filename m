From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mage: init at 1.7.1
Date: Sat, 08 Sep 2018 23:54:10 +0000
Message-ID: <46407.patch.eedd8ac1bbde@nixpkgs.nixlore.dev>
In-Reply-To: <46407@nixpkgs.nixlore.dev>
References: <46407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46407/commits/eedd8ac1bbdec43ff9ab44c8ec1778961ea6e455
X-GitHub-Login: swdunlop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/mage/default.nix     | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/build-managers/mage/default.nix b/pkgs/development/tools/build-managers/mage/default.nix
index 830cc2c8ddb0..bce8dedbf58a 100644
--- a/pkgs/development/tools/build-managers/mage/default.nix
+++ b/pkgs/development/tools/build-managers/mage/default.nix
@@ -1,25 +1,26 @@
-{  buildGoPackage, fetchFromGitHub, lib  }:
+{ buildGoPackage, fetchFromGitHub, lib }:
 
 with lib;
 
 buildGoPackage rec {
   name = "mage-${version}";
-  version = "1.2.4";
-  rev = "v${version}";
+  version = "1.7.1";
 
   goPackagePath = "github.com/magefile/mage";
   subPackages = [ "." ];
 
   src = fetchFromGitHub {
-    inherit rev;
     owner = "magefile";
     repo = "mage";
-    sha256 = "1870pgxsbhj54z8ks26pzidzsr2mfl1g226gw9j6s3xjdbbslylk";
+    rev = "v${version}";
+    sha256 = "0n4k5dy338rxwzj654smxzlanmd0zws6mdzv0wc4byqjhr7mqhg2";
   };
-  
-  # ex: from pkgs/development/tools/dep/default.nix
-  # buildFlagsArray = ("-ldflags=-s -w -X main.commitHash=${rev} -X main.version=${version}");
-  buildFlagsArray = ("-ldflags=-X github.com/magefile/mage/mage.gitTag=${rev}");
+
+  buildFlagsArray = [ 
+    "-ldflags="
+    "-X github.com/magefile/mage/mage.commitHash=v${version}"
+    "-X github.com/magefile/mage/mage.gitTag=v${version}"
+  ];
 
   meta = {
     description = "A Make/Rake-like Build Tool Using Go";
