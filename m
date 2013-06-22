From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/47] Fix a bug where the src was copied in `installationPhase'.
Date: Sat, 22 Jun 2013 00:04:50 +0000
Message-ID: <664.patch.a211ed596695@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/a211ed596695cdc9778e649c461f5eab644beffe
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/applications/editors/emacs-modes/package-el/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs-modes/package-el/default.nix b/pkgs/applications/editors/emacs-modes/package-el/default.nix
index 31f1d9fe507d..255e2b806174 100644
--- a/pkgs/applications/editors/emacs-modes/package-el/default.nix
+++ b/pkgs/applications/editors/emacs-modes/package-el/default.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation ({
 
   installPhase = ''
     runHook preInstall
+    # Remove the installation file we copied overin the unpackPhase.
+    rm ${packageFile};
     cp -r * $out/
     runHook postInstall
   '';
