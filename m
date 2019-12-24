From: "Oren Rozen" <countoren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] vsode-utils: extracting attributes to limit input range
Date: Tue, 24 Dec 2019 18:18:49 +0000
Message-ID: <76427.patch.2d594255550a@nixpkgs.nixlore.dev>
In-Reply-To: <76427@nixpkgs.nixlore.dev>
References: <76427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76427/commits/2d594255550afad5a41f50598e1d410db20013be
X-GitHub-Login: countoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/mktplcExtRefToFetchArgs.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/mktplcExtRefToFetchArgs.nix b/pkgs/misc/vscode-extensions/mktplcExtRefToFetchArgs.nix
index 21bdd0f6d7b1..a781250fc18b 100644
--- a/pkgs/misc/vscode-extensions/mktplcExtRefToFetchArgs.nix
+++ b/pkgs/misc/vscode-extensions/mktplcExtRefToFetchArgs.nix
@@ -1,8 +1,8 @@
-ext: 
+{ publisher, name, version, sha256 ? "" }:
 {
-  url = "https://${ext.publisher}.gallery.vsassets.io/_apis/public/gallery/publisher/${ext.publisher}/extension/${ext.name}/${ext.version}/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage";
-  sha256 = ext.sha256;
+  url = "https://${publisher}.gallery.vsassets.io/_apis/public/gallery/publisher/${publisher}/extension/${name}/${version}/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage";
+  sha256 = sha256;
   # The `*.vsix` file is in the end a simple zip file. Change the extension
   # so that existing `unzip` hooks takes care of the unpacking.
-  name = "${ext.publisher}-${ext.name}.zip";
+  name = "${publisher}-${name}.zip";
 }
