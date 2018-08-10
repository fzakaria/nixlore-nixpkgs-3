From: "Michael Peyton Jones" <me@michaelpj.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] enlightenment: include desktop-file-utils
Date: Fri, 10 Aug 2018 10:14:00 +0000
Message-ID: <44866.patch.3e40304ff058@nixpkgs.nixlore.dev>
In-Reply-To: <44866@nixpkgs.nixlore.dev>
References: <44866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44866/commits/3e40304ff058ac66320efe248fa7c0361885e557
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/x11/desktop-managers/enlightenment.nix  | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/enlightenment.nix b/nixos/modules/services/x11/desktop-managers/enlightenment.nix
index da3287aaea6e..ee819cb88d7b 100644
--- a/nixos/modules/services/x11/desktop-managers/enlightenment.nix
+++ b/nixos/modules/services/x11/desktop-managers/enlightenment.nix
@@ -33,7 +33,12 @@ in
       pkgs.xorg.xauth # used by kdesu
       pkgs.gtk2 # To get GTK+'s themes.
       pkgs.tango-icon-theme
+
+      # having these utilities on the path makes the system 
+      # path builder update mime entries
       pkgs.shared-mime-info
+      pkgs.desktop-file-utils
+
       pkgs.gnome2.gnomeicontheme
       pkgs.xorg.xcursorthemes
     ];
