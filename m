From: "Ian Duncan" <ian@iankduncan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove unnecessary conditional
Date: Fri, 27 Feb 2015 15:06:27 +0000
Message-ID: <6590.patch.bf45ee500dd7@nixpkgs.nixlore.dev>
In-Reply-To: <6590@nixpkgs.nixlore.dev>
References: <6590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6590/commits/bf45ee500dd73128fc092b3b6e0185c4002a0953
X-GitHub-Login: iand675
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/noip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/noip/default.nix b/pkgs/tools/networking/noip/default.nix
index e2f1dc9cf1f6..bfd9b90b6b13 100644
--- a/pkgs/tools/networking/noip/default.nix
+++ b/pkgs/tools/networking/noip/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   makeFlags = [ "PREFIX=\${out}" ];
   installPhase =
     ''
-      if [ ! -d "$out/bin" ]; then mkdir -p $out/bin;fi
+      mkdir -p $out/bin
       cp noip2 $out/bin
     '';
 
