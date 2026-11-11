From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kener: 4.1.10 -> 4.3.3
Date: Wed, 11 Nov 2026 13:39:35 +0000
Message-ID: <586724.patch.054365bd9a26@nixpkgs.nixlore.dev>
In-Reply-To: <586724@nixpkgs.nixlore.dev>
References: <586724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586724/commits/054365bd9a26737a9a26135cf8f8aada556c4423
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kener/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/kener/package.nix b/pkgs/by-name/ke/kener/package.nix
index 873316495bd7..3f56849776ea 100644
--- a/pkgs/by-name/ke/kener/package.nix
+++ b/pkgs/by-name/ke/kener/package.nix
@@ -11,16 +11,16 @@ buildNpmPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "kener";
-  version = "4.1.10";
+  version = "4.3.3";
 
   src = fetchFromGitHub {
     owner = "rajnandan1";
     repo = "kener";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-93g27YDXaMD9typWyJzPSP9QbH00OH/jrbU0cAdPELw=";
+    hash = "sha256-sCgR21ZEgLcXJ3OHZD6ROpvYzOjsnyPOHAqtvUB49VM=";
   };
 
-  npmDepsHash = "sha256-ihUpG+AGR8PVnqv8ao0VAn3j78W6eUxY8Zxca5Xnp+s=";
+  npmDepsHash = "sha256-2PMRA3eR+eKsdK/IUR34ViZnuD8Xu775VRLpxgoW0/M=";
   postFixup = ''
     makeWrapper ${nodejs}/bin/node $out/bin/kener-server \
       --add-flags $out/lib/node_modules/kener/build/main.js \
