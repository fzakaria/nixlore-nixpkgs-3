From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/71] ocamlPackages.hol_light: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:26 +0000
Message-ID: <605990.patch.6851176881db@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/6851176881dbe8f5974be16e77e3492042ad690a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140426.C7myTIMqXsAnD9BS7GMoIhc4DLnWmVuxId0DKUKaACI@z>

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
