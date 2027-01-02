From: "isaac" <coding@askyourself.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdf-oxide: test the packages that get built
Date: Sat, 02 Jan 2027 16:12:26 +0000
Message-ID: <610670.patch.ee64abd032ab@nixpkgs.nixlore.dev>
In-Reply-To: <610670@nixpkgs.nixlore.dev>
References: <610670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610670/commits/ee64abd032ab91240058022791174cda7c753c23
X-GitHub-Login: isaacthekind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6, claude-opus-5-6)
---
 pkgs/by-name/pd/pdf-oxide/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pd/pdf-oxide/package.nix b/pkgs/by-name/pd/pdf-oxide/package.nix
index 0cca281abc53..36bcd3971bf3 100644
--- a/pkgs/by-name/pd/pdf-oxide/package.nix
+++ b/pkgs/by-name/pd/pdf-oxide/package.nix
@@ -26,6 +26,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--package=pdf_oxide_mcp"
   ];
 
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
