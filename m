From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melpaStablePackages.caml: don't run configure
Date: Sat, 18 Nov 2017 18:39:57 +0000
Message-ID: <31798.patch.a558da3f7ecc@nixpkgs.nixlore.dev>
In-Reply-To: <31798@nixpkgs.nixlore.dev>
References: <31798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31798/commits/a558da3f7eccde7162dbfd6561e43c30c6d802f1
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/melpa-stable-packages.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
index 03121edada0a..97148e928e6b 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
@@ -45,6 +45,11 @@ self:
       # upstream issue: missing file header
       bufshow = markBroken super.bufshow;
 
+      # upstream issue: comes with a broken configure file
+      caml = super.caml.overrideAttrs (oldAttrs: rec {
+        configureScript = "true";
+      });
+
       # part of a larger package
       # upstream issue: missing package version
       cmake-mode = markBroken (dontConfigure super.cmake-mode);
