From: "Florent Becker" <Florent.Becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackagesNg.caml: do not run ocaml's configure phase
Date: Mon, 11 Dec 2017 08:57:36 +0000
Message-ID: <32559.patch.519a57372091@nixpkgs.nixlore.dev>
In-Reply-To: <32559@nixpkgs.nixlore.dev>
References: <32559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32559/commits/519a5737209158de5b7b37562f09317cdccd4b19
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/melpa-packages.nix       | 3 +++
 .../applications/editors/emacs-modes/melpa-stable-packages.nix | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
index d8b548b03e49..b6cd881205f9 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
@@ -46,6 +46,9 @@ self:
       # upstream issue: missing file header
       bufshow = markBroken super.bufshow;
 
+      # part of a larger package
+      caml = dontConfigure super.caml;
+
       # part of a larger package
       # upstream issue: missing package version
       cmake-mode = markBroken (dontConfigure super.cmake-mode);
diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
index 0550a1bbd3ff..b02adeefa2a7 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
@@ -45,6 +45,9 @@ self:
       # upstream issue: missing file header
       bufshow = markBroken super.bufshow;
 
+      # part of a larger package
+      caml = dontConfigure super.caml;
+
       # part of a larger package
       # upstream issue: missing package version
       cmake-mode = markBroken (dontConfigure super.cmake-mode);
