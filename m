From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slackdump: 4.5.5 -> 4.6.1
Date: Wed, 09 Dec 2026 21:14:09 +0000
Message-ID: <600026.patch.9474e5f4fc2c@nixpkgs.nixlore.dev>
In-Reply-To: <600026@nixpkgs.nixlore.dev>
References: <600026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600026/commits/9474e5f4fc2cfe72933a31fa44531f7df9336cbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slackdump/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slackdump/package.nix b/pkgs/by-name/sl/slackdump/package.nix
index 5f0b5e88e1da..54feb9d6ea35 100644
--- a/pkgs/by-name/sl/slackdump/package.nix
+++ b/pkgs/by-name/sl/slackdump/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "slackdump";
-  version = "4.5.5";
+  version = "4.6.1";
 
   src = fetchFromGitHub {
     owner = "rusq";
     repo = "slackdump";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FMWHxhkcLy+x8mUqcsnS4gPk+ZYQ8vD70O4qnIjODPs=";
+    hash = "sha256-fZrHn4S7TfyziJZvOgUq7uM3lh6LY8YY34NH8bzlle8=";
   };
 
   nativeCheckInputs = lib.optional stdenv.hostPlatform.isDarwin darwin.IOKitTools;
@@ -35,7 +35,7 @@ buildGoModule (finalAttrs: {
       "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$"
     ];
 
-  vendorHash = "sha256-YrSC5p7f4Ihhk5Xt5lKD6buVqlqR4mIfwlRTomDrNv4=";
+  vendorHash = "sha256-IkKTdKUqH0Yd8vtxY0q9bH60wwEToEthR2xAl/EmsIk=";
 
   __darwinAllowLocalNetworking = true;
 
