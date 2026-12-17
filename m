From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rekor-cli: 1.6.5 -> 1.6.6
Date: Thu, 17 Dec 2026 09:47:37 +0000
Message-ID: <603610.patch.0cdf991b816a@nixpkgs.nixlore.dev>
In-Reply-To: <603610@nixpkgs.nixlore.dev>
References: <603610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603610/commits/0cdf991b816a49f6ba9406637645d19570c81b60
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d6117bd5c1baff67f51ecaab48c0662073690dd5)
---
 pkgs/tools/security/rekor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/rekor/default.nix b/pkgs/tools/security/rekor/default.nix
index c86dd48ee080..a667ee46e27b 100644
--- a/pkgs/tools/security/rekor/default.nix
+++ b/pkgs/tools/security/rekor/default.nix
@@ -15,13 +15,13 @@ let
     }:
     buildGoModule rec {
       inherit pname;
-      version = "1.6.5";
+      version = "1.6.6";
 
       src = fetchFromGitHub {
         owner = "sigstore";
         repo = "rekor";
         rev = "v${version}";
-        hash = "sha256-yoS0lLT/Fy0Qwy8kDRZemrSNqUteEuraBKkB0rUCeNM=";
+        hash = "sha256-5gusgQv9xYnft6irz+NbLxG3gsSF+2+M4GdtqU16xkc=";
         # populate values that require us to use git. By doing this in postFetch we
         # can delete .git afterwards and maintain better reproducibility of the src.
         leaveDotGit = true;
@@ -34,7 +34,7 @@ let
         '';
       };
 
-      vendorHash = "sha256-ZOHOk9kccsvhGXWaH4FEt8y0MpbxI/aqGXSdyai+qzw=";
+      vendorHash = "sha256-1Ek5JI8GcDGl5THqvgWbmimsxMK0NBaWlaDBmQh0t2Y=";
 
       nativeBuildInputs = [ installShellFiles ];
 
