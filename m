From: "Roman Firment" <romanfirment@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.mhutchie.git-graph: init at 1.22.0
Date: Thu, 30 Apr 2020 10:54:49 +0000
Message-ID: <86393.patch.d67546e24900@nixpkgs.nixlore.dev>
In-Reply-To: <86393@nixpkgs.nixlore.dev>
References: <86393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86393/commits/d67546e249009116441381046da999b45bc30359
X-GitHub-Login: firmero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

View a Git Graph of your repository, and perform Git actions from the
graph.
---
 pkgs/misc/vscode-extensions/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 433371e079e0..0e95af7fabdf 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -84,6 +84,18 @@ in
     };
   };
 
+  mhutchie.git-graph = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "git-graph";
+      publisher = "mhutchie";
+      version = "1.22.0";
+      sha256 = "06j49pxz9vp6z4hax60jsn4fa2iig76d8p9cjhdhbvmyil0dgggx";
+    };
+    meta = {
+      license = stdenv.lib.licenses.mit;
+    };
+  };
+ 
   ms-azuretools.vscode-docker = buildVscodeMarketplaceExtension {
     mktplcRef = {
       name = "vscode-docker";
