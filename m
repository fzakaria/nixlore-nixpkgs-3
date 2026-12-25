From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] whatsapp-chat-exporter: check version via --help
Date: Fri, 25 Dec 2026 22:07:03 +0000
Message-ID: <607413.patch.a2b85e9ffa19@nixpkgs.nixlore.dev>
In-Reply-To: <607413@nixpkgs.nixlore.dev>
References: <607413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607413/commits/a2b85e9ffa19f841d75867d9f72ddbe2b95572a0
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Sonnet 5.6)
---
 pkgs/by-name/wh/whatsapp-chat-exporter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix b/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
index 8172af41a014..7407c9e925de 100644
--- a/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
+++ b/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
@@ -47,6 +47,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "Whatsapp_Chat_Exporter" ];
 
+  versionCheckProgramArg = "--help";
+
   passthru = {
     optional-dependencies = with python3Packages; {
       android_backup = [
