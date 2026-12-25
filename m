From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] whatsapp-chat-exporter: add withMediaTimestamp option
Date: Fri, 25 Dec 2026 22:07:04 +0000
Message-ID: <607413.patch.3abb7f8ada95@nixpkgs.nixlore.dev>
In-Reply-To: <607413@nixpkgs.nixlore.dev>
References: <607413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607413/commits/3abb7f8ada95df341d447b93870a044aedaf0bbc
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Sonnet 5.6)
---
 pkgs/by-name/wh/whatsapp-chat-exporter/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix b/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
index 7407c9e925de..654af690aa4e 100644
--- a/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
+++ b/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
+  withMediaTimestamp ? true,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -26,7 +27,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
       jinja2
       tqdm
     ]
-    ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+    ++ finalAttrs.passthru.optional-dependencies.android_backup
+    ++ lib.optionals withMediaTimestamp finalAttrs.passthru.optional-dependencies.media_timestamp;
 
   nativeCheckInputs = [
     versionCheckHook
