From: "Jeff Zellner" <jeffz@eml.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "add goimports package"
Date: Tue, 02 Jun 2015 17:36:00 +0000
Message-ID: <8134.patch.e619b667fd69@nixpkgs.nixlore.dev>
In-Reply-To: <8134@nixpkgs.nixlore.dev>
References: <8134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8134/commits/e619b667fd69946e436875883f3564594954c6fe
X-GitHub-Login: sofuture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/goimports/default.nix | 34 --------------------
 pkgs/top-level/all-packages.nix              |  2 --
 2 files changed, 36 deletions(-)
 delete mode 100644 pkgs/development/tools/goimports/default.nix

diff --git a/pkgs/development/tools/goimports/default.nix b/pkgs/development/tools/goimports/default.nix
deleted file mode 100644
index 91bd207581da..000000000000
--- a/pkgs/development/tools/goimports/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ stdenv, lib, go, fetchurl, fetchgit, fetchFromGitHub }:
-
-stdenv.mkDerivation rec {
-  rev = "7534f4943d94a318edde90212439e538ed54cdde";
-  version = "git-2015-04-26";
-  name = "goimports-${version}";
-
-  buildInputs = [ go ];
-
-  src = fetchFromGitHub {
-    inherit rev;
-    owner = "golang";
-    repo = "tools";
-    sha256 = "12ybykrn92l7awav0wkx9yqpc5z0pdwwi29qs9mdr2xspx61rb50";
-  };
-
-  buildPhase = ''
-    export GOPATH=$src
-    go build -v -o goimports golang.org/x/tools/cmd/goimports
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mv goimports $out/bin
-  '';
-
-  meta = with lib; {
-    description = "Import management tool for go";
-    homepage = https://godoc.org/golang.org/x/tools/cmd/goimports;
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ jzellner ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a8a09cbf0e4..906394ac7a1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9828,8 +9828,6 @@ let
 
   godep = callPackage ../development/tools/godep { };
 
-  goimports = callPackage ../development/tools/goimports { };
-
   gogoclient = callPackage ../os-specific/linux/gogoclient { };
 
   nss_ldap = callPackage ../os-specific/linux/nss_ldap { };
