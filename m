From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whatsapp-chat-exporter: add withMediaTimestamp option
Date: Fri, 25 Dec 2026 22:07:03 +0000
Message-ID: <607413.patch.b0c9ba35f024@nixpkgs.nixlore.dev>
In-Reply-To: <607413@nixpkgs.nixlore.dev>
References: <607413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607413/commits/b0c9ba35f024195be35ec50e9dac88574bf6ce9f
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Sonnet 5.6)
---
 pkgs/by-name/wh/whatsapp-chat-exporter/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix b/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
index 9d2adbb0dd39..a46484dcd103 100644
--- a/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
+++ b/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
@@ -5,6 +5,7 @@
   addBinToPathHook,
   versionCheckHook,
   nix-update-script,
+  withMediaTimestamp ? true,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -27,7 +28,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
       jinja2
       tqdm
     ]
-    ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+    ++ finalAttrs.passthru.optional-dependencies.android_backup
+    ++ lib.optionals withMediaTimestamp finalAttrs.passthru.optional-dependencies.media_timestamp;
 
   nativeCheckInputs = [
     addBinToPathHook
