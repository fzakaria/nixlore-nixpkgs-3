From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ha-mcp: run unit tests in passthru.tests
Date: Tue, 29 Dec 2026 12:38:00 +0000
Message-ID: <608916.patch.d0aa4253d5fe@nixpkgs.nixlore.dev>
In-Reply-To: <608916@nixpkgs.nixlore.dev>
References: <608916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608916/commits/d0aa4253d5fe6019f7ca61838c5205b4ac8b82fe
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/development/python-modules/ha-mcp/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
index e954bb983f6a..1ba740232665 100644
--- a/pkgs/development/python-modules/ha-mcp/default.nix
+++ b/pkgs/development/python-modules/ha-mcp/default.nix
@@ -12,6 +12,7 @@
   exceptiongroup,
   gitMinimal,
   griffelib,
+  home-assistant,
   httpx,
   httpx2,
   joserfc,
@@ -188,6 +189,14 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
+  passthru.tests.unit = home-assistant.python3Packages.ha-mcp.overridePythonAttrs (old: {
+    doCheck = true;
+    nativeCheckInputs = old.nativeCheckInputs ++ [
+      home-assistant.python3Packages.homeassistant
+      home-assistant.python3Packages.pytest-homeassistant
+    ];
+  });
+
   pythonImportsCheck = [ "ha_mcp" ];
 
   meta = {
