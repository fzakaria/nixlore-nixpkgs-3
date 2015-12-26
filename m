From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: make xkbdir configurable
Date: Sat, 26 Dec 2015 01:23:39 +0000
Message-ID: <11930.c167269465@nixpkgs.nixlore.dev>
In-Reply-To: <11930@nixpkgs.nixlore.dev>
References: <11930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11930#issuecomment-167269465
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes it, the reference to the store path in the default value is not allowed as that would show up in the docs.

``` patch
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 2bcaf2c..197e079 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -281,8 +281,8 @@ in
       };

       xkbDir = mkOption {
-        type = types.str;
-        default = "${pkgs.xkeyboard_config}/etc/X11/xkb";
+        type = types.nullOr types.str;
+        default = null;
         description = ''
         Path used for -xkbdir xserver parameter.
         '';
@@ -435,7 +435,9 @@ in

   ###### implementation

-  config = mkIf cfg.enable {
+  config = let
+    xkbDir = if cfg.xkbDir != null then cfg.xkbDir else "${pkgs.xkeyboard_config}/etc/X11/xkb";
+  in mkIf cfg.enable {

     hardware.opengl.enable = mkDefault true;

@@ -470,7 +472,7 @@ in
             target = "X11/xorg.conf";
           }
           # -xkbdir command line option does not seems to be passed to xkbcomp.
-          { source = "${cfg.xkbDir}";
+          { source = "${xkbDir}";
             target = "X11/xkb";
           }
         ]);
@@ -536,7 +538,7 @@ in
       [ "-ac"
         "-terminate"
         "-config ${configFile}"
-        "-xkbdir" "${cfg.xkbDir}"
+        "-xkbdir" "${xkbDir}"
       ] ++ optional (cfg.display != null) ":${toString cfg.display}"
         ++ optional (cfg.tty     != null) "vt${toString cfg.tty}"
         ++ optionals (cfg.display != null) [ "-logfile" "/var/log/X.${toString cfg.display}.log" ]
```

(This probably can be done in a more elegant way)
