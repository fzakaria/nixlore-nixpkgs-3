From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kochi-substitute: set __structuredAttrs, strictDeps
Date: Tue, 29 Dec 2026 22:50:28 +0000
Message-ID: <609185.patch.fa2e87dfaf16@nixpkgs.nixlore.dev>
In-Reply-To: <609185@nixpkgs.nixlore.dev>
References: <609185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609185/commits/fa2e87dfaf166bc0e3a3bdb18deb4aad43dd4e18
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kochi-substitute/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ko/kochi-substitute/package.nix b/pkgs/by-name/ko/kochi-substitute/package.nix
index 2eee05042061..0c3f0dfb4bcb 100644
--- a/pkgs/by-name/ko/kochi-substitute/package.nix
+++ b/pkgs/by-name/ko/kochi-substitute/package.nix
@@ -10,6 +10,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kochi-substitute";
   version = "20030809";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "mirror://debian/pool/main/t/ttf-kochi/ttf-kochi-gothic_${finalAttrs.version}-15_all.deb";
     sha256 = "6e2311cd8e880a9328e4d3eef34a1c1f024fc87fba0dce177a0e1584a7360fea";
