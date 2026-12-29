From: "guicybercode" <euguigom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.pure: fix check phase with fish 4.10
Date: Tue, 29 Dec 2026 16:30:25 +0000
Message-ID: <609002.patch.55f5c86e4185@nixpkgs.nixlore.dev>
In-Reply-To: <609002@nixpkgs.nixlore.dev>
References: <609002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609002/commits/55f5c86e4185ebb273aacffa1a063ef08157a105
X-GitHub-Login: guicybercode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fish 4.10 prints fish_default_mode_prompt without the trailing space, so the
expectation in tests/_pure_prompt_vimode.test.fish from pure 4.19.4 no
longer matches and the check phase fails on Hydra.

Upstream master still has the old expectation and v4.19.5 does not touch
the test, so adjust it in postPatch.

Fixes: https://github.com/NixOS/nixpkgs/issues/607789
---
 pkgs/shells/fish/plugins/pure.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/shells/fish/plugins/pure.nix b/pkgs/shells/fish/plugins/pure.nix
index 11c48da29dd3..01e2fd513739 100644
--- a/pkgs/shells/fish/plugins/pure.nix
+++ b/pkgs/shells/fish/plugins/pure.nix
@@ -19,6 +19,12 @@ buildFishPlugin (finalAttrs: {
 
   nativeCheckInputs = [ git ];
   checkPlugins = [ fishtape_3 ];
+
+  postPatch = ''
+    # fish 4.10 prints the mode prompt without the trailing space
+    substituteInPlace tests/_pure_prompt_vimode.test.fish \
+      --replace-fail "'[N] '" "'[N]'"
+  '';
   checkPhase = ''
     rm tests/pure_tools_installer.test.fish
     rm tests/_pure_uninstall.test.fish
