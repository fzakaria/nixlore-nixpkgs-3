From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/71] ocamlPackages.hol_light: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:26 +0000
Message-ID: <605990.patch.aea7fb006e34@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/aea7fb006e3449d926b24a2dbb580c28c6a7c134
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hol_light/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ho/hol_light/package.nix b/pkgs/by-name/ho/hol_light/package.nix
index 8e998e9c9b12..9b78543cf5ab 100644
--- a/pkgs/by-name/ho/hol_light/package.nix
+++ b/pkgs/by-name/ho/hol_light/package.nix
@@ -131,6 +131,8 @@ stdenv.mkDerivation (finalAttrs: {
     extraArgs = [ "--version-regex=Release-([\\d.]+)" ];
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Interactive theorem prover based on Higher-Order Logic";
     homepage = "http://www.cl.cam.ac.uk/~jrh13/hol-light/";
