From: "obadz" <dav-github@odav.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] environment.pathsToLink += [ "/share/applications" "/share/desktop-directories" "/share/icons" "/share/menus" "/share/mime" "/share/themes" ]
Date: Wed, 02 Sep 2015 22:41:48 +0000
Message-ID: <9622.patch.0bb123d3bcbc@nixpkgs.nixlore.dev>
In-Reply-To: <9622@nixpkgs.nixlore.dev>
References: <9622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9622/commits/0bb123d3bcbc4a292f1b252badc59adaca574177
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(adding common desktop locations and locations specified in
http://standards.freedesktop.org/menu-spec/1.1/)
---
 nixos/modules/config/system-path.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index 3a9a09ee87c1..3241780a3a71 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -106,13 +106,19 @@ in
         "/lib"
         "/man"
         "/sbin"
+        "/share/applications"
+        "/share/desktop-directories"
         "/share/doc"
         "/share/emacs"
+        "/share/icons"
         "/share/info"
         "/share/man"
+        "/share/menus"
+        "/share/mime"
         "/share/nano"
         "/share/org"
         "/share/terminfo"
+        "/share/themes"
         "/share/vim-plugins"
       ];
 
