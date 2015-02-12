From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] patch shebangs in boot script
Date: Thu, 12 Feb 2015 20:19:08 +0000
Message-ID: <6322.patch.e44bf7ade97a@nixpkgs.nixlore.dev>
In-Reply-To: <6322@nixpkgs.nixlore.dev>
References: <6322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6322/commits/e44bf7ade97a4653a53cb643eb1ca037deb46a52
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/head.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index 9d7cd4482d2f..5ffe421f08cd 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
 
   postUnpack = ''
     pushd ghc-${builtins.substring 0 7 rev}
+    patchShebangs .
     ./boot
     popd
   '';
