From: "Roman Firment" <romanfirment@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.slevesque.vscode-hexdump: init at 1.7.2
Date: Thu, 30 Apr 2020 11:18:14 +0000
Message-ID: <86395.patch.13b296e1c15b@nixpkgs.nixlore.dev>
In-Reply-To: <86395@nixpkgs.nixlore.dev>
References: <86395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86395/commits/13b296e1c15b084e65c968969707899f635d0357
X-GitHub-Login: firmero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Display a specified file in hexadecimal.
---
 pkgs/misc/vscode-extensions/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 433371e079e0..13ad21387a3c 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -178,6 +178,18 @@ in
     };
   };
 
+  slevesque.vscode-hexdump = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "vscode-hexdump";
+      publisher = "slevesque";
+      version = "1.7.2";
+      sha256 = "0l1nm0w3615fha65kpv3ada5vnnaw2wgjwlksi4lda3qxlbwrchj";
+    };
+    meta = {
+      license = stdenv.lib.licenses.mit;
+    };
+  };
+
   vscodevim.vim = buildVscodeMarketplaceExtension {
     mktplcRef = {
       name = "vim";
