From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onmetal-image: enable structuredAttrs
Date: Tue, 22 Dec 2026 21:58:11 +0000
Message-ID: <606166.patch.5eedc74dfe0f@nixpkgs.nixlore.dev>
In-Reply-To: <606166@nixpkgs.nixlore.dev>
References: <606166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606166/commits/5eedc74dfe0f64d285ad087f60cb6fc7462f4d64
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onmetal-image/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/on/onmetal-image/package.nix b/pkgs/by-name/on/onmetal-image/package.nix
index bee2a87afd06..47fcbbac4e1e 100644
--- a/pkgs/by-name/on/onmetal-image/package.nix
+++ b/pkgs/by-name/on/onmetal-image/package.nix
@@ -31,6 +31,8 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/onmetal-image completion zsh)
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Onmetal OCI Image Specification, Library and Tooling";
     homepage = "https://github.com/onmetal/onmetal-image";
