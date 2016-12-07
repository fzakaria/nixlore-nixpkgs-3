From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] AgdaStdlib: 0.12 -> 2.5.1.1
Date: Wed, 07 Dec 2016 03:13:06 +0000
Message-ID: <20962.patch.7daa31b6a90e@nixpkgs.nixlore.dev>
In-Reply-To: <20962@nixpkgs.nixlore.dev>
References: <20962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20962/commits/7daa31b6a90e5b7b0c5d84ce693ece90d73a466c
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same version which is meant to come with haskellPackages.Agda
---
 pkgs/development/libraries/agda/agda-stdlib/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/agda/agda-stdlib/default.nix b/pkgs/development/libraries/agda/agda-stdlib/default.nix
index 24ba50387a4d..ea86b1af615b 100644
--- a/pkgs/development/libraries/agda/agda-stdlib/default.nix
+++ b/pkgs/development/libraries/agda/agda-stdlib/default.nix
@@ -1,14 +1,15 @@
 { stdenv, agda, fetchFromGitHub, ghcWithPackages }:
 
 agda.mkDerivation (self: rec {
-  version = "0.12";
+  version = "2.5.1.1";
   name = "agda-stdlib-${version}";
 
   src = fetchFromGitHub {
     repo = "agda-stdlib";
     owner = "agda";
-    rev = "v${version}";
-    sha256 = "1n5hn3xa0bqyq8rjvfsfmh6z3l8rr4z3s7gyfmf3kiv9f235bnd2";
+    # The git hash from the std-lib subrepo from the Agda repository.
+    rev = "2e32e924f4d9bc76edf00f6f00f04cf73dba3fb6";
+    sha256 = "0j6k0sjrbc0kdh34xi3bqmk7m24aq102hwd11s8jwrl7p6znil3w";
   };
 
   nativeBuildInputs = [ (ghcWithPackages (self : [ self.filemanip ])) ];
