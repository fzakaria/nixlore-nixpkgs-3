From: "Benjamin Saunders" <ben.e.saunders@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] structured-haskell-mode: fix emacs package
Date: Tue, 07 Jun 2016 03:28:29 +0000
Message-ID: <16033.patch.eecebcd0580f@nixpkgs.nixlore.dev>
In-Reply-To: <16033@nixpkgs.nixlore.dev>
References: <16033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16033/commits/eecebcd0580ff1627e99c110de903810159a2751
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This emacs package requires the binary from the external package to be
in exec-path.
---
 pkgs/top-level/emacs-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 9c0f8a1f10c7..0878a6adeb8b 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -1531,6 +1531,7 @@ let
     src = external.structured-haskell-mode.src;
     packageRequires = [ haskell-mode ];
     fileSpecs = [ "elisp/*.el" ];
+    propagatedUserEnvPkgs = [ external.structured-haskell-mode ];
 
     meta = {
       description = "Structured editing Emacs mode for Haskell";
