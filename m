From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] melpa-stable: Don't `markBroken rcirc-menu` (that doesn't exist)
Date: Mon, 15 Jan 2018 20:18:46 +0000
Message-ID: <33910.patch.e73ac924c623@nixpkgs.nixlore.dev>
In-Reply-To: <33910@nixpkgs.nixlore.dev>
References: <33910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33910/commits/e73ac924c62369cc4ac05912e7a67facfc2e66b8
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This `markBroken` annotation was either added in error (by me), or the
package was removed from melpa-stable, but either way, it's no longer
in that package set, so remove the annotation.
---
 .../applications/editors/emacs-modes/melpa-stable-packages.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
index 6d23d508228b..a2ba794933ea 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
@@ -164,9 +164,6 @@ self:
       # upstream issue: missing file header
       qiita = markBroken super.qiita;
 
-      # upstream issue: missing file header
-      rcirc-menu = markBroken super.rcirc-menu;
-
       # upstream issue: missing file header
       speech-tagger = markBroken super.speech-tagger;
 
