From: "Filip Brcic" <brcha@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Removed libdbusmenu-gtk3 from buildInputs as suggested
Date: Wed, 12 Feb 2020 03:33:30 +0000
Message-ID: <79889.patch.294bd6b38580@nixpkgs.nixlore.dev>
In-Reply-To: <79889@nixpkgs.nixlore.dev>
References: <79889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79889/commits/294bd6b38580621977370cab3c5c4d33b37fa5e3
X-GitHub-Login: brcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 80a90ff20e6d..20e2600d382f 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -59,7 +59,7 @@ in
 
     buildInputs = (if stdenv.isDarwin
       then [ unzip ]
-      else [ gtk2 at-spi2-atk libdbusmenu-gtk3 wrapGAppsHook ] ++ atomEnv.packages)
+      else [ gtk2 at-spi2-atk wrapGAppsHook ] ++ atomEnv.packages)
         ++ [ libsecret libXScrnSaver ];
 
     nativeBuildInputs = lib.optional (!stdenv.isDarwin) autoPatchelfHook;
