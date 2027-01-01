From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bichon: 2.4.6 -> 2.5.0
Date: Fri, 01 Jan 2027 01:36:34 +0000
Message-ID: <610017.patch.62b79ec3f81e@nixpkgs.nixlore.dev>
In-Reply-To: <610017@nixpkgs.nixlore.dev>
References: <610017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610017/commits/62b79ec3f81e101c1546754d3b0821031f97ed39
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bichon/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bi/bichon/package.nix b/pkgs/by-name/bi/bichon/package.nix
index d9e2d86f8246..99d9acaddf2f 100644
--- a/pkgs/by-name/bi/bichon/package.nix
+++ b/pkgs/by-name/bi/bichon/package.nix
@@ -18,24 +18,24 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bichon";
-  version = "2.4.6";
+  version = "2.5.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustmailer";
     repo = "bichon";
     tag = finalAttrs.version;
-    hash = "sha256-2PftskqFAKFktaVjsIf1/2otU9fABEZ4bKdw0DKJtVw=";
+    hash = "sha256-Y2L0OzUuvxqrfImGKaNtv3fSevwzKyrL/9egdnxVg1c=";
   };
 
-  cargoHash = "sha256-vdz6NcRXT9LdT80FrH8ZxkVPc4sx3qWmzNJzd6+QyKM=";
+  cargoHash = "sha256-OXhBiY+C+XhjJZRjsv6Nq3mXl5QwMAIGsq7Plfbj3s4=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     sourceRoot = "${finalAttrs.src.name}/web";
     fetcherVersion = 4;
-    hash = "sha256-gXl9w2jmK1eYgV8MjTCEKLbO4bGwJUBYzFSkfMMM99I=";
+    hash = "sha256-Ra259vFW79PiHCRwx+mdhLUSS3Np3rE7cq1Pzc3w0XE=";
   };
   pnpmRoot = "web";
 
@@ -54,6 +54,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.GIT_HASH = finalAttrs.src.rev;
 
+  # Remove jemalloc override from nixpkgs, since tikv-jemalloc-sys fails to build with it
+  postConfigure = ''
+    unset JEMALLOC_OVERRIDE
+  '';
+
   preBuild = ''
     # Build web frontend before rust build
     pushd web
