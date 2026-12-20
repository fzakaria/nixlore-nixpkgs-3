From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tsx: fix missing package.json
Date: Sun, 20 Dec 2026 02:43:13 +0000
Message-ID: <604914.patch.b392d6cc8213@nixpkgs.nixlore.dev>
In-Reply-To: <604914@nixpkgs.nixlore.dev>
References: <604914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604914/commits/b392d6cc82135f26c414d7e761ee9599841f7403
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ts/tsx/package.nix b/pkgs/by-name/ts/tsx/package.nix
index 70a4b176eeca..9205d0384402 100644
--- a/pkgs/by-name/ts/tsx/package.nix
+++ b/pkgs/by-name/ts/tsx/package.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/{bin,lib/tsx}
-    cp -r {dist,node_modules} $out/lib/tsx
+    cp -r {dist,node_modules,package.json} $out/lib/tsx
     chmod +x $out/lib/tsx/dist/cli.mjs
     ln -s $out/lib/tsx/dist/cli.mjs $out/bin/tsx
 
