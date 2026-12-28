From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] fishPlugins.pure: fix vi mode prompt test
Date: Mon, 28 Dec 2026 00:55:34 +0000
Message-ID: <608285.patch.208608c4cde4@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/208608c4cde4b78af71f7d05c144c5d7871e7caf
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/pure.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/shells/fish/plugins/pure.nix b/pkgs/shells/fish/plugins/pure.nix
index 11c48da29dd3..27c7737e2b64 100644
--- a/pkgs/shells/fish/plugins/pure.nix
+++ b/pkgs/shells/fish/plugins/pure.nix
@@ -19,6 +19,12 @@ buildFishPlugin (finalAttrs: {
 
   nativeCheckInputs = [ git ];
   checkPlugins = [ fishtape_3 ];
+
+  postPatch = ''
+    substituteInPlace tests/_pure_prompt_vimode.test.fish \
+      --replace-fail "'[N] '(set_color normal)" "'[N]'(set_color --reset)"
+  '';
+
   checkPhase = ''
     rm tests/pure_tools_installer.test.fish
     rm tests/_pure_uninstall.test.fish
