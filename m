From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] git: enable python when it's available
Date: Sat, 10 Oct 2026 20:49:59 +0000
Message-ID: <572595.patch.631af2044953@nixpkgs.nixlore.dev>
In-Reply-To: <572595@nixpkgs.nixlore.dev>
References: <572595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572595/commits/631af20449537835df618d9119ec11035bc008ce
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a cross-compilation issue with Cygwin
---
 pkgs/by-name/gi/git/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 8eb998257976..5fa99f6406d5 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -39,7 +39,7 @@
   guiSupport ? false,
   # Disable the manual since libxslt doesn't seem to parse the files correctly.
   withManual ? !stdenv.hostPlatform.useLLVM,
-  pythonSupport ? true,
+  pythonSupport ? lib.meta.availableOn stdenv.hostPlatform python3,
   withpcre2 ? true,
   sendEmailSupport ? perlSupport,
   nixosTests,
