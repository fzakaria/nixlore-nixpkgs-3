From: "angristan" <angristan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] vscodium: fix archive format for darwin
Date: Mon, 29 Apr 2019 13:44:26 +0000
Message-ID: <60423.patch.5e4982f7f64d@nixpkgs.nixlore.dev>
In-Reply-To: <60423@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423/commits/5e4982f7f64d8178e1b077569b3172266b3183ad
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscodium.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index 93ee0178df29..5ebfccc79bb3 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -30,8 +30,8 @@ callPackage ./generic.nix (args // rec {
   }.${system};
 
   src = fetchurl {
-    name = "VSCodium_${version}_${plat}.${archive_fmt}";
-    url = "https://github.com/VSCodium/vscodium/releases/download/${version}/VSCodium-${plat}-${version}.tar.gz";
+    # name = "VSCodium_${version}_${plat}.${archive_fmt}";
+    url = "https://github.com/VSCodium/vscodium/releases/download/${version}/VSCodium-${plat}-${version}.${archive_fmt}";
     inherit sha256;
   };
 
