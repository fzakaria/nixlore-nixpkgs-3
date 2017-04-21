From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] madonctl: 0.1.0 -> 1.1.0
Date: Fri, 21 Apr 2017 12:39:02 +0000
Message-ID: <25086.patch.ce301fd4ab47@nixpkgs.nixlore.dev>
In-Reply-To: <25086@nixpkgs.nixlore.dev>
References: <25086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25086/commits/ce301fd4ab47269d7758450f40659a6b7cd728f3
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/madonctl/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/madonctl/default.nix b/pkgs/applications/misc/madonctl/default.nix
index cd2f926a3071..af8d00b59bfb 100644
--- a/pkgs/applications/misc/madonctl/default.nix
+++ b/pkgs/applications/misc/madonctl/default.nix
@@ -2,18 +2,25 @@
 
 buildGoPackage rec {
   name = "madonctl-${version}";
-  version = "0.1.0";
-  rev = "8d14d4d0847fe200d11c0b3f7a6252da5e687078";
+  version = "1.1.0";
 
   goPackagePath = "github.com/McKael/madonctl";
 
   src = fetchFromGitHub {
-    inherit rev;
     owner = "McKael";
     repo = "madonctl";
-    sha256 = "1nd07frifkw21av9lczm12ffky10ycv9ya501mihm82c78jk1sn5";
+    rev  = "v${version}";
+    sha256 = "1dnc1xaafhwhhf5afhb0wc2wbqq0s1r7qzj5k0xzc58my541gadc";
   };
 
+  # How to update:
+  # go get -u github.com/McKael/madonctl
+  # cd $GOPATH/src/github.com/McKael/madonctl
+  # git checkout v<version-number>
+  # go2nix save
+
+  goDeps = ./deps.nix;
+
   meta = with stdenv.lib; {
     description = "CLI for the Mastodon social network API";
     homepage = https://github.com/McKael/madonctl;
