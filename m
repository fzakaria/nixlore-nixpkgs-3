From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scc: enable structuredAttrs
Date: Wed, 16 Dec 2026 19:22:32 +0000
Message-ID: <603371.patch.862f9bf9c913@nixpkgs.nixlore.dev>
In-Reply-To: <603371@nixpkgs.nixlore.dev>
References: <603371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603371/commits/862f9bf9c91387861c05764d43e5fbb90bb2265f
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sc/scc/package.nix b/pkgs/by-name/sc/scc/package.nix
index 84c18fdd4fd3..5c40e3ef818c 100644
--- a/pkgs/by-name/sc/scc/package.nix
+++ b/pkgs/by-name/sc/scc/package.nix
@@ -30,6 +30,8 @@ buildGoModule (finalAttrs: {
   # scc has a scripts/ sub-package that's for testing.
   excludedPackages = [ "scripts" ];
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/boyter/scc";
     description = "Very fast accurate code counter with complexity calculations and COCOMO estimates written in pure Go";
