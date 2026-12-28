From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gemini-cli: unpin nodejs version
Date: Mon, 28 Dec 2026 22:10:07 +0000
Message-ID: <608688.patch.9961abecb1d9@nixpkgs.nixlore.dev>
In-Reply-To: <608688@nixpkgs.nixlore.dev>
References: <608688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608688/commits/9961abecb1d930d32ac7cfb468c50101b58b8947
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
(cherry picked from commit f6e6a54a0e147fd156a5ccd01847c971def4ebd1)
---
 pkgs/by-name/ge/gemini-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
index 2d9d3561760b..07e38451d7de 100644
--- a/pkgs/by-name/ge/gemini-cli/package.nix
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -9,7 +9,7 @@
   clang_20,
   libsecret,
   ripgrep,
-  nodejs_22,
+  nodejs,
   nix-update-script,
 }:
 
@@ -24,9 +24,9 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-pabav4ehssc3oQFuF4MgnSG7Ql1r5Y6n+ZzYbgh5tz8=";
   };
 
-  nodejs = nodejs_22;
-
-  npmDepsHash = "sha256-Df1EVzKYWo5o2cvP3kFGcNKEuDu3fZno4OTKBe37IK8=";
+  inherit nodejs;
+  npmDepsHash = "sha256-laBG+2KBrBa6FKtPze+lJHg/6t8FWNVr8rTmr27HdKM=";
+  npmDepsFetcherVersion = 2;
 
   dontPatchElf = stdenv.hostPlatform.isDarwin;
 
