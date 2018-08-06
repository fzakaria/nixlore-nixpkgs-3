From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] emacs-evil-search-highlight-persist: add dependencies
Date: Mon, 06 Aug 2018 08:57:26 +0000
Message-ID: <44543.patch.64c0d50fc33b@nixpkgs.nixlore.dev>
In-Reply-To: <44543@nixpkgs.nixlore.dev>
References: <44543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44543/commits/64c0d50fc33b2e00e1d6ee8f698bfdccf1801a51
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/melpa-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
index 7520db00851d..d91e985da2b7 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
@@ -81,6 +81,11 @@ self:
           (attrs.nativeBuildInputs or []) ++ [ external.git ];
       });
 
+      # missing dependencies
+      evil-search-highlight-persist = super.evil-search-highlight-persist.overrideAttrs (attrs: {
+        packageRequires = with self; [ evil highlight ];
+      });
+
       # missing OCaml
       flycheck-ocaml = markBroken super.flycheck-ocaml;
 
