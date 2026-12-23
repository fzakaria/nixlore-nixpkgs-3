From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gam: skip python metadata check
Date: Wed, 23 Dec 2026 20:52:40 +0000
Message-ID: <606632.patch.02ad201c2374@nixpkgs.nixlore.dev>
In-Reply-To: <606632@nixpkgs.nixlore.dev>
References: <606632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606632/commits/02ad201c23749725199a5481d6805c0e271274a3
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/ga/gam/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
index f41d7c0b4c70..d7760a449997 100644
--- a/pkgs/by-name/ga/gam/package.nix
+++ b/pkgs/by-name/ga/gam/package.nix
@@ -70,6 +70,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "gam" ];
 
+  # Python project is called gam7
+  dontCheckPythonMetadata = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
