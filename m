From: "Alexandre Peyroux" <alex@xn--wxa.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] insync: Check if arch is x86_64 before downloading the binary.
Date: Wed, 31 May 2017 23:46:20 +0000
Message-ID: <26291.patch.b9ac399efb4f@nixpkgs.nixlore.dev>
In-Reply-To: <26291@nixpkgs.nixlore.dev>
References: <26291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26291/commits/b9ac399efb4f72016ef11fb93dd6ce3495df94c0
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/insync/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/insync/default.nix b/pkgs/applications/networking/insync/default.nix
index d0c75bf26983..052b06444a9a 100644
--- a/pkgs/applications/networking/insync/default.nix
+++ b/pkgs/applications/networking/insync/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     	sha256 = "1gf1qg7mkbcgqhwxkiljmd1w2zvarq6vhxhips3w06bqdyg12210";
       }
     else
-      throw "insync is not supported on ${stdenv.system}";
+      throw "${name} is not supported on ${stdenv.system}";
 
   buildInputs = [ makeWrapper ];
 
