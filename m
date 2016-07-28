From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] spaceline: melpa-stable no longer requires melpa powerline
Date: Thu, 28 Jul 2016 00:04:15 +0000
Message-ID: <17324.patch.967bb7e195e0@nixpkgs.nixlore.dev>
In-Reply-To: <17324@nixpkgs.nixlore.dev>
References: <17324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17324/commits/967bb7e195e06552122490fecfb472c05dd1c2cd
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/melpa-stable-packages.nix             | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
index 297e04e0e487..0e90f7adf279 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
@@ -132,10 +132,6 @@ self:
       # upstream issue: missing file header
       qiita = markBroken super.qiita;
 
-      spaceline = super.spaceline.override {
-        inherit (self.melpaPackages) powerline;
-      };
-
       # upstream issue: missing file header
       speech-tagger = markBroken super.speech-tagger;
 
