From: "B" <32319131+btlvr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Don't force GCC
Date: Sat, 15 Feb 2020 20:39:51 +0000
Message-ID: <80201.patch.4270ee336430@nixpkgs.nixlore.dev>
In-Reply-To: <80201@nixpkgs.nixlore.dev>
References: <80201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80201/commits/4270ee3364300810c420353d758a22ddc4b76955
X-GitHub-Login: btlvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/tools/security/dumpasn1/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/dumpasn1/default.nix b/pkgs/tools/security/dumpasn1/default.nix
index a1baa0e2ee54..abfd83447628 100644
--- a/pkgs/tools/security/dumpasn1/default.nix
+++ b/pkgs/tools/security/dumpasn1/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     sha256 = "06bc3qhf137aj5dd1vjxgnfpd41mg00c9qvgfd5dijzrgfl66fa1";
   };
 
-  buildPhase = "gcc ./dumpasn1.c";
+  buildPhase = "$CC ./dumpasn1.c";
 
   installPhase = ''
     mkdir -p $out/bin
