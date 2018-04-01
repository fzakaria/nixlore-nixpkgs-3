From: =?utf-8?q?Johannes_L=C3=B6tzsch?= <github@johannesloetzsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate/mate-screensaver: fixed unixAuth
Date: Sun, 01 Apr 2018 17:04:38 +0000
Message-ID: <38302.patch.1ab373614624@nixpkgs.nixlore.dev>
In-Reply-To: <38302@nixpkgs.nixlore.dev>
References: <38302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38302/commits/1ab373614624078e58542ebbe1abcc533af292ec
X-GitHub-Login: johannesloetzsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this fix, it's not possible to unlock the mate-screensaver.
---
 nixos/modules/services/x11/desktop-managers/mate.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/mate.nix b/nixos/modules/services/x11/desktop-managers/mate.nix
index 0117dc9d132b..db83aaf3c19f 100644
--- a/nixos/modules/services/x11/desktop-managers/mate.nix
+++ b/nixos/modules/services/x11/desktop-managers/mate.nix
@@ -108,6 +108,8 @@ in
     services.gnome3.gnome-keyring.enable = true;
     services.upower.enable = config.powerManagement.enable;
 
+    security.pam.services."mate-screensaver".unixAuth = true;
+
     environment.pathsToLink = [ "/share" ];
   };
 
