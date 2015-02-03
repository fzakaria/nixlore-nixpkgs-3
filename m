From: "Luca Bruno" <lethalman88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/22] Drop cjdcmd because of broken go crypto
Date: Tue, 03 Feb 2015 17:16:54 +0000
Message-ID: <6119.patch.3e20e4c5e649@nixpkgs.nixlore.dev>
In-Reply-To: <6119@nixpkgs.nixlore.dev>
References: <6119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6119/commits/3e20e4c5e649e435fc714a9b14f54d7da9367115
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cjdns/cjdcmd-ng/default.nix    | 42 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 2 files changed, 43 deletions(-)
 delete mode 100644 pkgs/tools/networking/cjdns/cjdcmd-ng/default.nix

diff --git a/pkgs/tools/networking/cjdns/cjdcmd-ng/default.nix b/pkgs/tools/networking/cjdns/cjdcmd-ng/default.nix
deleted file mode 100644
index fde962c17227..000000000000
--- a/pkgs/tools/networking/cjdns/cjdcmd-ng/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ stdenv, buildGoPackage, goPackages, fetchurl, cjdns }:
-
-with goPackages;
-
-let
-  go-cjdns = buildGoPackage rec {
-    version = "2.1.0";
-    name = "go-cjdns-${version}";
-
-    goPackagePath = "github.com/ehmry/go-cjdns";
-    subPackages = [ "admin" "config" "key" ];
-
-    src = fetchurl {
-      url = "https://${goPackagePath}/archive/v${version}.tar.gz";
-      name = "${name}.tar.gz";
-      sha256 = "1ys47zdz9dv45w5j31z020z72yy6yrfas9c5777mwl42925s9bnf";
-    };
-    buildInputs = [ goconvey ];
-    propagatedBuildInputs = [ crypto go-bencode ];
-  };
-in
-let version = "0.8.3"; in
-buildGoPackage rec {
-  name = "cjdcmd-ng-${version}";
-  goPackagePath = "github.com/ehmry/cjdcmd-ng";
-
-  src = fetchurl {
-    url = "https://${goPackagePath}/archive/v${version}.tar.gz";
-    name = "${name}.tar.gz";
-    sha256 = "10j2f00byz4vrcyk8mxw5f9l8ikkdmi8044mnnwndkjky3m9xj43";
-  };
-
-  buildInputs = [ go-cjdns cobra ];
-
-  meta = with stdenv.lib; {
-    description = "Utility for interacting with CJDNS";
-    homepage = https://github.com/ehmry/cjdcmd-ng;
-    mantainers = with maintainers; [ emery ];
-    license = licenses.gpl3Plus;
-    platforms = cjdns.meta.platforms;
-  };
-}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d541dfcee591..4aa544f2f38b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -878,7 +878,6 @@ let
   chunksync = callPackage ../tools/backup/chunksync { };
 
   cjdns = callPackage ../tools/networking/cjdns { };
-  cjdcmd-ng = callPackage ../tools/networking/cjdns/cjdcmd-ng { };
 
   cksfv = callPackage ../tools/networking/cksfv { };
 
