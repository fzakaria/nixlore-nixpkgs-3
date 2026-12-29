From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] bitwarden-directory-connector: fail on unsupported Node versions
Date: Tue, 29 Dec 2026 09:56:35 +0000
Message-ID: <608865.patch.7d9569b9ec3a@nixpkgs.nixlore.dev>
In-Reply-To: <608865@nixpkgs.nixlore.dev>
References: <608865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608865/commits/7d9569b9ec3ae272d5c5fc74ac0879598772031a
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229095635.kN-LJlQzLlScREEuVZiUpZ1rdeTkKDnoklDQ4GxDvI8@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/bi/bitwarden-directory-connector/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
index 4b430ec4fe92..6f93d186f11b 100644
--- a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
+++ b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
@@ -58,6 +58,7 @@ buildNpmPackage (finalAttrs: {
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
   makeCacheWritable = true;
+  npmFlags = [ "--engine-strict" ];
   npmBuildScript = if cli then "build:cli:prod" else "build:dist";
 
   preBuild = ''
