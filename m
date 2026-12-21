From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] vscode-extensions.chenglou92.rescript-vscode: do not redundantly set structuredAttrs
Date: Mon, 21 Dec 2026 14:41:53 +0000
Message-ID: <605566.patch.1e89ace0a9d5@nixpkgs.nixlore.dev>
In-Reply-To: <605566@nixpkgs.nixlore.dev>
References: <605566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605566/commits/1e89ace0a9d5bd112eb6b699d29789b5c651d298
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../chenglou92.rescript-vscode/rescript-editor-analysis.nix      | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix
index 4e697e23b3dd..9a3cf6efb195 100644
--- a/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix
+++ b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix
@@ -18,7 +18,6 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     hash = "sha256-bGCQ/HC6ItQMR0v0wLsF9pNX/Y1sBnp7E+Am0flWhGk=";
   };
 
-  strictDeps = true;
   nativeBuildInputs = [
     ocamlPackages.cppo
   ];
