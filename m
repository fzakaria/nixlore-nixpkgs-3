From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] emacsPackageNg: Mark some broken packages...broken
Date: Mon, 18 Dec 2017 19:15:27 +0000
Message-ID: <32820.patch.e529c6fd1f6d@nixpkgs.nixlore.dev>
In-Reply-To: <32820@nixpkgs.nixlore.dev>
References: <32820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32820/commits/e529c6fd1f6d74a6682c362c4c1cd529a164de5e
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/melpa-packages.nix | 9 +++++++++
 .../editors/emacs-modes/melpa-stable-packages.nix        | 6 ++++++
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
index b6cd881205f9..6f9cc976da1e 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
@@ -138,6 +138,9 @@ self:
       # missing OCaml
       ocp-indent = markBroken super.ocp-indent;
 
+      # upstream issue: missing dependency
+      org-readme = markBroken super.org-readme;
+
       # upstream issue: missing file header
       perl-completion = markBroken super.perl-completion;
 
@@ -172,6 +175,9 @@ self:
       # upstream issue: missing file header
       stgit = markBroken super.stgit;
 
+      # upstream issue: missing file header
+      tawny-mode = markBroken super.tawny-mode;
+
       # upstream issue: missing file header
       textmate = markBroken super.textmate;
 
@@ -181,6 +187,9 @@ self:
       # upstream issue: missing file header
       voca-builder = markBroken super.voca-builder;
 
+      # upstream issue: missing dependency
+      weechat-alert = markBroken super.weechat-alert;
+
       # upstream issue: missing file header
       window-numbering = markBroken super.window-numbering;
 
diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
index b02adeefa2a7..a2feba752bfa 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
@@ -79,6 +79,9 @@ self:
         inherit (self.melpaPackages) ess popup;
       };
 
+      # upstream issue: doesn't build
+      eterm-256color = markBroken super.emacs-256color;
+
       # upstream issue: missing dependency highlight
       evil-search-highlight-persist = markBroken super.evil-search-highlight-persist;
 
@@ -149,6 +152,9 @@ self:
       # upstream issue: missing file header
       stgit = markBroken super.stgit;
 
+      # upstream issue: missing file header
+      tawny-mode = markBroken super.tawny-mode;
+
       # upstream issue: missing file header
       textmate = markBroken super.textmate;
 
