From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] amdapp-sdk: fix x86 arch typo
Date: Sat, 06 Apr 2013 16:42:32 +0000
Message-ID: <452.patch.3bb28d5be243@nixpkgs.nixlore.dev>
In-Reply-To: <452@nixpkgs.nixlore.dev>
References: <452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452/commits/3bb28d5be2433de0a01cd5251d5d3c4f34fb3902
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/amdapp-sdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/misc/amdapp-sdk/default.nix b/pkgs/development/misc/amdapp-sdk/default.nix
index 34140a900462..f47a8983f017 100644
--- a/pkgs/development/misc/amdapp-sdk/default.nix
+++ b/pkgs/development/misc/amdapp-sdk/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
          else "32";
 
   arch = if stdenv.system == "x86_64-linux" then "x86_64"
-         else "i686";
+         else "x86";
 
   # TODO: Add optional aparapi support
   patches = [ ./01-remove-aparapi-samples.patch ];
