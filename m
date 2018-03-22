From: "Matthew Justin Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "melpaStablePackages.caml: don't run configure"
Date: Thu, 22 Mar 2018 16:33:00 +0000
Message-ID: <37635.patch.6ff61bb5f932@nixpkgs.nixlore.dev>
In-Reply-To: <37635@nixpkgs.nixlore.dev>
References: <37635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37635/commits/6ff61bb5f93277a4f3878497e63947c14c1187d5
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/melpa-stable-packages.nix            | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
index 7104feaf25ec..a2ba794933ea 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
@@ -48,11 +48,6 @@ self:
       # upstream issue: missing file header
       bufshow = markBroken super.bufshow;
 
-      # upstream issue: comes with a broken configure file
-      caml = super.caml.overrideAttrs (oldAttrs: rec {
-        configureScript = "true";
-      });
-
       # part of a larger package
       caml = dontConfigure super.caml;
 
