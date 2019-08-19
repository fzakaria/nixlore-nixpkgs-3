From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt5: init
Date: Mon, 19 Aug 2019 21:46:09 +0000
Message-ID: <66392.rc315425976@nixpkgs.nixlore.dev>
In-Reply-To: <66392.rc315423413@nixpkgs.nixlore.dev>
References: <66392@nixpkgs.nixlore.dev> <66392.rc315423413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66392#discussion_r315425976
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
> @@ -0,0 +1,102 @@
> [...]
> +  cfg = config.qt5;
> +
> +  determinePackages = platform: style:
> +    if (platform == "gnome" && style == "adwaita") then [ pkgs.qgnomeplatform pkgs.adwaita-qt ]
> +    else if (platform == "gtk2" && style != "adwaita") then [ pkgs.qtstyleplugins ]
> +    else throw "`qt5.platformTheme` ${platform} and `qt5.style` ${style} are not compatable.";
> +
> +  packages = determinePackages cfg.platformTheme cfg.style;

I just wanted it to be easy to expand with more conditions, how about?
```diff
diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
index 91f1adca220..5f806b113e4 100644
--- a/nixos/modules/config/qt5.nix
+++ b/nixos/modules/config/qt5.nix
@@ -6,12 +6,12 @@ let
 
   cfg = config.qt5;
 
-  determinePackages = platform: style:
-    if (platform == "gnome" && style == "adwaita") then [ pkgs.qgnomeplatform pkgs.adwaita-qt ]
-    else if (platform == "gtk2" && style != "adwaita") then [ pkgs.qtstyleplugins ]
-    else throw "`qt5.platformTheme` ${platform} and `qt5.style` ${style} are not compatable.";
+  isQGnome = cfg.platformTheme == "gnome" && cfg.style == "adwaita";
+  isQtStyle = cfg.platformTheme == "gtk2" && cfg.style != "adwaita";
 
-  packages = determinePackages cfg.platformTheme cfg.style;
+  packages = if isQGnome then [ pkgs.qgnomeplatform pkgs.adwaita-qt ]
+    else if isQtStyle then [ pkgs.qtstyleplugins ]
+    else throw "`qt5.platformTheme` ${cfg.platformTheme} and `qt5.style` ${cfg.style} are not compatable.";
 
 in
 
```
