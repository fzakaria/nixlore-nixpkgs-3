From: "Mikkel Christiansen" <mikkel@rheosystems.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Remove unneeded version of assertions package.
Date: Wed, 13 May 2015 21:01:52 +0000
Message-ID: <7836.patch.305f38b12a96@nixpkgs.nixlore.dev>
In-Reply-To: <7836@nixpkgs.nixlore.dev>
References: <7836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7836/commits/305f38b12a967cfa375981de09ea99fb0150402c
X-GitHub-Login: mschristiansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mongodb-tools/assertions.nix | 19 -------------------
 1 file changed, 19 deletions(-)
 delete mode 100644 pkgs/tools/misc/mongodb-tools/assertions.nix

diff --git a/pkgs/tools/misc/mongodb-tools/assertions.nix b/pkgs/tools/misc/mongodb-tools/assertions.nix
deleted file mode 100644
index 37c6b349f449..000000000000
--- a/pkgs/tools/misc/mongodb-tools/assertions.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ goPackages, fetchurl, callPackage }:
-
-with goPackages;
-let
-  oglematchers = callPackage ./oglematchers.nix {};
-in
-buildGoPackage rec {
-  version = "1.4.0";
-  name = "assertions-${version}";
-  goPackagePath = "github.com/smartystreets/assertions";
-  src = fetchurl {
-    name = "${name}.tar.gz";
-    url = "https://github.com/smartystreets/assertions/archive/${version}.tar.gz";
-    sha256 = "1y2rxgj2mj4lqwhbn20ipavh7ap5py1lfpf5kmkb9d3ia2h16sz3";
-  };
-  subPackages = [ "reporting" ];
-  # goTestInputs = [ ogletest ];
-  doCheck = false;
-}
