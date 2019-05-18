From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.alanz.vscode-hie-server: init at 0.0.25
Date: Sat, 18 May 2019 23:59:10 +0000
Message-ID: <61692.patch.4e57c5e6f069@nixpkgs.nixlore.dev>
In-Reply-To: <61692@nixpkgs.nixlore.dev>
References: <61692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61692/commits/4e57c5e6f0692d8fa04301e8af2527189f22c78f
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 340e21473f20ca32492bf24613d5d3c1cf46df89)
---
 pkgs/misc/vscode-extensions/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 9774ae8771d3..9117364b8205 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -11,6 +11,19 @@ in
 # "${mktplcRef.publisher}.${mktplcRef.name}".
 #
 rec {
+
+  alanz.vscode-hie-server = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "vscode-hie-server";
+      publisher = "alanz";
+      version = "0.0.25"; # see the note above
+      sha256 = "0m21w03v94qxm0i54ki5slh6rg7610zfxinfpngr0hfpgw2nnxvc";
+    };
+    meta = {
+      license = stdenv.lib.licenses.mit;
+    };
+  };
+
   bbenoist.Nix = buildVscodeMarketplaceExtension {
     mktplcRef = {
         name = "Nix";
