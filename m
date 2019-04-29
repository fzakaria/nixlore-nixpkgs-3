From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.formulahendry.auto-close-tag: init at 0.5.6
Date: Mon, 29 Apr 2019 05:18:22 +0000
Message-ID: <60405.patch.db8affc6a052@nixpkgs.nixlore.dev>
In-Reply-To: <60405@nixpkgs.nixlore.dev>
References: <60405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60405/commits/db8affc6a052339e57e571722bcd84848917e795
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 1c4c59f4ecb1..b972705f8726 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -36,6 +36,18 @@ rec {
     };
   };
 
+  formulahendry.auto-close-tag = buildVscodeMarketplaceExtension {
+     mktplcRef = {
+       name = "auto-close-tag";
+       publisher = "formulahendry";
+       version = "0.5.6";
+       sha256 = "058jgmllqb0j6gg5anghdp35nkykii28igfcwqgh4bp10pyvspg0";
+     };
+     meta = {
+       license = stdenv.lib.licenses.mit;
+     };
+   };
+
   justusadam.language-haskell = buildVscodeMarketplaceExtension {
     mktplcRef = {
       name = "language-haskell";
