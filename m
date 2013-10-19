From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Emacs: Fix TRAMP and enable nix-mode
Date: Sat, 19 Oct 2013 19:22:20 +0000
Message-ID: <1094.patch.ab70fdfcfda4@nixpkgs.nixlore.dev>
In-Reply-To: <1094@nixpkgs.nixlore.dev>
References: <1094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1094/commits/ab70fdfcfda41153fcbd38deed9fe2b312e13171
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* TRAMP's path is adjusted so that it finds ls and other binaries on NixOS systems
* Nix-mode is enabled by default for .nix and .nix.in files (loaded lazily).
---
 pkgs/applications/editors/emacs-24/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs-24/default.nix b/pkgs/applications/editors/emacs-24/default.nix
index 0dcb585e12e9..1426f0db2d4a 100644
--- a/pkgs/applications/editors/emacs-24/default.nix
+++ b/pkgs/applications/editors/emacs-24/default.nix
@@ -46,11 +46,17 @@ stdenv.mkDerivation rec {
                           (append (reverse (mapcar (lambda (x) (concat x "/share/emacs/site-lisp/"))
                                                    (split-string (getenv "NIX_PROFILES"))))
                            load-path)))
+
+    ;; enable nix-mode (lazy)
+    (autoload 'nix-mode "nix-mode" "Major mode for editing Nix expressions." t)
+    (push '("\\\\.nix\\\\'" . nix-mode) auto-mode-alist)
+    (push '("\\\\.nix.in\\\\'" . nix-mode) auto-mode-alist)
+        
+    ;; make tramp work for NixOS machines
+    (eval-after-load 'tramp '(add-to-list 'tramp-remote-path "/run/current-system/sw/bin"))
     EOF
   '';
 
-
-
   doCheck = true;
 
   meta = with stdenv.lib; {
