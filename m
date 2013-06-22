From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/47] emacsPackages: Don't copy everything to $out.
Date: Sat, 22 Jun 2013 00:04:55 +0000
Message-ID: <664.patch.9f03472cd6e1@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/9f03472cd6e1d423ac31f4db1f10ab4a4bf42095
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a bug where the env-vars file was copied, generating
collisions.

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/applications/editors/emacs-modes/package-el/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs-modes/package-el/default.nix b/pkgs/applications/editors/emacs-modes/package-el/default.nix
index b9f255e762ff..5f10abebda8c 100644
--- a/pkgs/applications/editors/emacs-modes/package-el/default.nix
+++ b/pkgs/applications/editors/emacs-modes/package-el/default.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation ({
     runHook preInstall
     # Remove the installation file we copied overin the unpackPhase.
     rm ${packageFile};
-    cp -r * $out/
+    cp -rv share $out/
     runHook postInstall
   '';
 
