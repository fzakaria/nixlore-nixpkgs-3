From: "Luke Gorrie" <luke@snabb.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pharo vm: Add cairo as runtime dependency
Date: Sun, 03 Apr 2016 01:57:42 +0000
Message-ID: <14414.patch.827aac1c622a@nixpkgs.nixlore.dev>
In-Reply-To: <14414@nixpkgs.nixlore.dev>
References: <14414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14414/commits/827aac1c622a3d681bcb66f1603cac5757bbc8fa
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/pharo/vm/build-vm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/pharo/vm/build-vm.nix b/pkgs/development/pharo/vm/build-vm.nix
index 3dfe913145ce..5090139ea007 100644
--- a/pkgs/development/pharo/vm/build-vm.nix
+++ b/pkgs/development/pharo/vm/build-vm.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [ bash unzip cmake glibc openssl gcc mesa freetype xorg.libX11 xorg.libICE xorg.libSM alsaLib cairo pharo-share ];
+  propagatedBuildInputs = [ cairo ];
 
   meta = {
     description = "Clean and innovative Smalltalk-inspired environment";
