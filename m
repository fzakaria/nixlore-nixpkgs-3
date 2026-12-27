From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] cfitsio: enable structuredAttrs
Date: Sun, 27 Dec 2026 04:26:28 +0000
Message-ID: <607904.patch.8abf14b9b299@nixpkgs.nixlore.dev>
In-Reply-To: <607904@nixpkgs.nixlore.dev>
References: <607904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607904/commits/8abf14b9b299f4489ab160f781f7e7b1a41a051b
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfitsio/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cf/cfitsio/package.nix b/pkgs/by-name/cf/cfitsio/package.nix
index ca634ad98ba7..9e4d44eb2f49 100644
--- a/pkgs/by-name/cf/cfitsio/package.nix
+++ b/pkgs/by-name/cf/cfitsio/package.nix
@@ -83,6 +83,8 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = gitUpdater { rev-prefix = "${finalAttrs.pname}-"; };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://heasarc.gsfc.nasa.gov/docs/software/fitsio/";
     description = "Library for reading and writing FITS data files";
