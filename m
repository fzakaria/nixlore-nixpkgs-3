From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] networkmanager: no need for parallel building flag, drop
Date: Tue, 30 Apr 2019 13:55:13 +0000
Message-ID: <60491.patch.47bf62c0c998@nixpkgs.nixlore.dev>
In-Reply-To: <60491@nixpkgs.nixlore.dev>
References: <60491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60491/commits/47bf62c0c998f0c1b76ca556983f5863428b8046
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per reviewer feedback, thanks!

Co-Authored-By: dtzWill <github@wdtz.org>
---
 pkgs/tools/networking/network-manager/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
index aab05d236de1..79913d439687 100644
--- a/pkgs/tools/networking/network-manager/default.nix
+++ b/pkgs/tools/networking/network-manager/default.nix
@@ -87,7 +87,6 @@ in stdenv.mkDerivation rec {
 
   doCheck = false; # requires /sys, the net
 
-  enableParallelBuilding = true;
 
   postPatch = ''
     patchShebangs ./tools
