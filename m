From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-gmessages: 26.11 -> 26.12
Date: Wed, 16 Dec 2026 17:45:57 +0000
Message-ID: <603303.patch.84f9f7914386@nixpkgs.nixlore.dev>
In-Reply-To: <603303@nixpkgs.nixlore.dev>
References: <603303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603303/commits/84f9f7914386e484c6ff473e4d12c0461e5d7ac6
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bcda18a5fe3ed9f5157a17713d69558da37e3a61)
---
 pkgs/by-name/ma/mautrix-gmessages/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-gmessages/package.nix b/pkgs/by-name/ma/mautrix-gmessages/package.nix
index 3f71dc0886a3..af903b2d0412 100644
--- a/pkgs/by-name/ma/mautrix-gmessages/package.nix
+++ b/pkgs/by-name/ma/mautrix-gmessages/package.nix
@@ -16,17 +16,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "mautrix-gmessages";
-  version = "26.11";
-  tag = "v0.2611.0";
+  version = "26.12";
+  tag = "v0.2612.0";
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "gmessages";
     inherit (finalAttrs) tag;
-    hash = "sha256-Z7Hv8OkQ1qbOLvQ11Vp9ssDXMT/V9Gva+S4eoDh7NgE=";
+    hash = "sha256-MZkPllaHRn/mg7jhYAYAOs450SyzVA8ZtGGTAZCZhm8=";
   };
 
-  vendorHash = "sha256-y2RHc948wDe+LTi8J+Nc7v43kIWsMO9mFVkDSOFKImU=";
+  vendorHash = "sha256-AhaFI0sYuShUsZx+PhDiemUiAo1ZCexZMABUiA9Kuk0=";
 
   ldflags = [
     "-s"
@@ -36,7 +36,7 @@ buildGoModule (finalAttrs: {
   ];
 
   buildInputs = lib.optional (!withGoolm) olm;
-  tags = lib.optional withGoolm "goolm";
+  tags = lib.optional (!withGoolm) "libolm";
 
   doCheck = true;
 
