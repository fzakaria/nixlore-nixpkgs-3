From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] eunomia: set __structuredAttrs, strictDeps
Date: Fri, 18 Dec 2026 23:03:13 +0000
Message-ID: <604439.patch.cfe9127bc326@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/cfe9127bc3261066d695a68898a58e6f192a607b
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/eunomia/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/eu/eunomia/package.nix b/pkgs/by-name/eu/eunomia/package.nix
index 21963015055f..89d24375ca7b 100644
--- a/pkgs/by-name/eu/eunomia/package.nix
+++ b/pkgs/by-name/eu/eunomia/package.nix
@@ -13,6 +13,9 @@ stdenvNoCC.mkDerivation {
   pname = "eunomia";
   version = "${majorVersion}.${minorVersion}";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchzip {
     url = "https://dotcolon.net/files/fonts/eunomia_${majorVersion}${minorVersion}.zip";
     hash = "sha256-Rd2EakaTWjzoEV00tHTgg/bXgJUFfPjCyQUWi7QhFG4=";
