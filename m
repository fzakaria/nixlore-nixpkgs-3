From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-python.python: pass every propagatedBuildInputs element to buildPythonPath
Date: Sun, 13 Dec 2026 05:00:02 +0000
Message-ID: <601685.patch.2f807bad2d70@nixpkgs.nixlore.dev>
In-Reply-To: <601685@nixpkgs.nixlore.dev>
References: <601685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601685/commits/2f807bad2d706034b081d0e8cb88c705a81e6a2a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../editors/vscode/extensions/ms-python.python/default.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
index d88989b0b40d..37c2c5e3f4a2 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
@@ -54,7 +54,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     rm -r python_files/lib
     mkdir -p python_files/lib/python/
     ln -s ${python3.pkgs.debugpy}/lib/*/site-packages/debugpy python_files/lib/python/
-    buildPythonPath "$propagatedBuildInputs"
+    buildPythonPath "''${propagatedBuildInputs[*]}"
     for i in python_files/*.py; do
       patchPythonScript "$i"
     done
