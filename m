From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] headscale: 0.29.8 -> 0.29.9
Date: Thu, 24 Dec 2026 09:41:18 +0000
Message-ID: <606832.patch.e86eb5674d5a@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/e86eb5674d5ade8e8553c79f9165f2683ea08318
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094118.lg8t5X7SkOXQ3YBpPkuUorK_Vuezh7D6cxQ-hMjvhiw@z>

Diff: https://github.com/juanfont/headscale/compare/v0.29.8...v0.29.9

Changelog: https://github.com/juanfont/headscale/releases/tag/v0.29.9
(cherry picked from commit 50a48469cf229c77f4a091b2adfe3dbe4b7891dd)
---
 pkgs/by-name/he/headscale/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/headscale/package.nix b/pkgs/by-name/he/headscale/package.nix
index 4d40d4d22f35..0894ddb31b20 100644
--- a/pkgs/by-name/he/headscale/package.nix
+++ b/pkgs/by-name/he/headscale/package.nix
@@ -12,22 +12,25 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "headscale";
-  version = "0.29.8";
+  version = "0.29.9";
 
   src = fetchFromGitHub {
     owner = "juanfont";
     repo = "headscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hb57o443dOI0PL0BiatIO0LjvjH5dOgjPXGNLCg8p0c=";
+    hash = "sha256-wvGWYKJl2pEfDYxq5nyNbRUgGOGQyx2JAZ68XGcDOu8=";
   };
 
   postPatch = ''
+    substituteInPlace go.mod \
+      --replace-fail "1.27.5" "1.27.4"
+
     substituteInPlace hscontrol/types/version.go \
       --replace-fail 'Version:   "dev"' 'Version: "${finalAttrs.version}"' \
       --replace-fail 'Commit:    "unknown"' 'Commit: "${finalAttrs.src.tag}"'
   '';
 
-  vendorHash = "sha256-ADl65VpgS3uKYX0dYkRPPKcOelD9sJdwlq+CA0eA7Nk=";
+  vendorHash = "sha256-MNDouH+24jQnAyM9jpkGsCDFQS8FX84um+dEjeUgjx8=";
 
   subPackages = [ "cmd/headscale" ];
 
