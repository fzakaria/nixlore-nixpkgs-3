From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release: add gnome3 closure
Date: Tue, 17 Sep 2019 21:49:19 +0000
Message-ID: <68987.patch.fb45993a6233@nixpkgs.nixlore.dev>
In-Reply-To: <68987@nixpkgs.nixlore.dev>
References: <68987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68987/commits/fb45993a6233a8e59005621f09648732fb2ccffd
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/release.nix b/nixos/release.nix
index c7c609658909..a4b6b6bb91a8 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -292,6 +292,12 @@ in rec {
         services.xserver.desktopManager.xfce.enable = true;
       });
 
+    gnome3 = makeClosure ({ ... }:
+      { services.xserver.enable = true;
+        services.xserver.displayManager.gdm.enable = true;
+        services.xserver.desktopManager.gnome3.enable = true;
+      });
+
     # Linux/Apache/PostgreSQL/PHP stack.
     lapp = makeClosure ({ pkgs, ... }:
       { services.httpd.enable = true;
