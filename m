From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/22] rustc: Re-enable doCheck on Darwin.
Date: Thu, 11 Aug 2016 09:09:55 +0000
Message-ID: <17660.patch.86326cbf5492@nixpkgs.nixlore.dev>
In-Reply-To: <17660@nixpkgs.nixlore.dev>
References: <17660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17660/commits/86326cbf549205f3c9e2bc338cc69dc02239dc3a
X-GitHub-Login: myguidingstar-zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index f67444eba62f..1bc001203e91 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -121,6 +121,6 @@ stdenv.mkDerivation {
   '';
 
   # Disable doCheck on Darwin to work around upstream issue
-  doCheck = !stdenv.isDarwin;
+  doCheck = true;
   dontSetConfigureCross = true;
 }
