From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-desktop: 2026.11.1 -> 2026.11.2
Date: Mon, 28 Dec 2026 10:57:36 +0000
Message-ID: <608415.patch.f97d647ea761@nixpkgs.nixlore.dev>
In-Reply-To: <608415@nixpkgs.nixlore.dev>
References: <608415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608415/commits/f97d647ea76189d5a7ae0a19f9edcaf52ab0eb11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 15c726612a45..d3ac5331634b 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -27,13 +27,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "bitwarden-desktop";
-  version = "2026.11.1";
+  version = "2026.11.2";
 
   src = fetchFromGitHub {
     owner = "bitwarden";
     repo = "clients";
     tag = "desktop-v${finalAttrs.version}";
-    hash = "sha256-V3CtHi1wBHl8fpe4rgfDRT+6zFBYWn8JdWni981a4oM=";
+    hash = "sha256-UhvvQUx7Pmbze9xtD91/2dKx5IP4tWuXfwEGb9q3j1I=";
   };
 
   patches = [
@@ -74,7 +74,7 @@ buildNpmPackage (finalAttrs: {
 
   npmWorkspace = "apps/desktop";
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-qvSiUTn+EJPmRB7ljT6NmGGzYvpbpiaufRHWUUpddOc=";
+  npmDepsHash = "sha256-8+VwivOeGyvzhRbU+1jcUFdTvUQ2o31BPGs2zYY5XE0=";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs)
