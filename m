From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] git: enable python when it's available
Date: Sat, 10 Oct 2026 20:49:59 +0000
Message-ID: <572595.patch.1cbfa305e6e7@nixpkgs.nixlore.dev>
In-Reply-To: <572595@nixpkgs.nixlore.dev>
References: <572595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572595/commits/1cbfa305e6e74fcde4f6858d1ecbba756f4f1989
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a cross-compilation issue with Cygwin

Assisted-by: Claude Code (claude-fable-5-2)
---
 pkgs/by-name/gi/git/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 453ff410290c..8d4cfa151799 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -39,7 +39,7 @@
   guiSupport ? false,
   # Disable the manual since libxslt doesn't seem to parse the files correctly.
   withManual ? !stdenv.hostPlatform.useLLVM,
-  pythonSupport ? true,
+  pythonSupport ? lib.meta.availableOn stdenv.hostPlatform python3 && !python3.meta.broken,
   withpcre2 ? true,
   sendEmailSupport ? perlSupport,
   nixosTests,
