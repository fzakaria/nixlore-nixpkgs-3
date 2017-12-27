From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] melpaStablePackages.eterm-256color: fix bad `markBroken`
Date: Wed, 27 Dec 2017 14:02:55 +0000
Message-ID: <33108.patch.8043782b8f3a@nixpkgs.nixlore.dev>
In-Reply-To: <33108@nixpkgs.nixlore.dev>
References: <33108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33108/commits/8043782b8f3a77e9943bb18c4238ff25db0704c2
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I type `emacs` much more readily than `eterm`.
---
 pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
index b0ccf8349ca0..486d392307a5 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
@@ -86,7 +86,7 @@ self:
       };
 
       # upstream issue: doesn't build
-      eterm-256color = markBroken super.emacs-256color;
+      eterm-256color = markBroken super.eterm-256color;
 
       # upstream issue: missing dependency highlight
       evil-search-highlight-persist = markBroken super.evil-search-highlight-persist;
