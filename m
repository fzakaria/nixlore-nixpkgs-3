From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Emacs: do not enable nix-mode in site-start
Date: Sat, 19 Oct 2013 19:22:21 +0000
Message-ID: <1094.patch.07e4c6ced5ed@nixpkgs.nixlore.dev>
In-Reply-To: <1094@nixpkgs.nixlore.dev>
References: <1094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1094/commits/07e4c6ced5edf4b3630bb2c709f38be1fd6944fe
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-24/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/editors/emacs-24/default.nix b/pkgs/applications/editors/emacs-24/default.nix
index 1426f0db2d4a..18e263dae67e 100644
--- a/pkgs/applications/editors/emacs-24/default.nix
+++ b/pkgs/applications/editors/emacs-24/default.nix
@@ -46,11 +46,6 @@ stdenv.mkDerivation rec {
                           (append (reverse (mapcar (lambda (x) (concat x "/share/emacs/site-lisp/"))
                                                    (split-string (getenv "NIX_PROFILES"))))
                            load-path)))
-
-    ;; enable nix-mode (lazy)
-    (autoload 'nix-mode "nix-mode" "Major mode for editing Nix expressions." t)
-    (push '("\\\\.nix\\\\'" . nix-mode) auto-mode-alist)
-    (push '("\\\\.nix.in\\\\'" . nix-mode) auto-mode-alist)
         
     ;; make tramp work for NixOS machines
     (eval-after-load 'tramp '(add-to-list 'tramp-remote-path "/run/current-system/sw/bin"))
