From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] curie: set __structuredAttrs, strictDeps
Date: Tue, 22 Dec 2026 18:53:14 +0000
Message-ID: <606062.patch.2cac0c10ded8@nixpkgs.nixlore.dev>
In-Reply-To: <606062@nixpkgs.nixlore.dev>
References: <606062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606062/commits/2cac0c10ded87edd3633a429c2bc75f3ce1dc7b5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curie/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cu/curie/package.nix b/pkgs/by-name/cu/curie/package.nix
index 262f6b6cb773..6279b002736a 100644
--- a/pkgs/by-name/cu/curie/package.nix
+++ b/pkgs/by-name/cu/curie/package.nix
@@ -9,6 +9,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "curie";
   version = "1.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "https://github.com/oppiliappan/curie/releases/download/v${finalAttrs.version}/curie-v${finalAttrs.version}.tar.gz";
     hash = "sha256-B89GNbOmm3lY/cRWQJEFu/5morCM/WrRQb/m6covbt8=";
