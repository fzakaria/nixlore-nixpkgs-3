From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gemini-cli: unpin nodejs version
Date: Wed, 16 Dec 2026 16:50:10 +0000
Message-ID: <603266.patch.f6e6a54a0e14@nixpkgs.nixlore.dev>
In-Reply-To: <603266@nixpkgs.nixlore.dev>
References: <603266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603266/commits/f6e6a54a0e147fd156a5ccd01847c971def4ebd1
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/ge/gemini-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
index 094e621edf8e..b35a2980c252 100644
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
 
   nativeBuildInputs = [
     jq
