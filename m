From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Sun, 27 Aug 2017 12:57:50 +0000
Message-ID: <28053.c325196778@nixpkgs.nixlore.dev>
In-Reply-To: <28053@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#issuecomment-325196778
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what's happening for GDM I think (other than the icons) is that we're re-building the gnome3.desktop file because xsession changes:

```diff
$ diff -u /nix/store/d3swfp1c27rywzcd9k7v93f5qvx0f7bd-desktops/gnome3.desktop /nix/store/y880fcvp5zhkv0rkzz7zp4y4lm0vbaj4-desktops/gnome3.desktop
--- /nix/store/d3swfp1c27rywzcd9k7v93f5qvx0f7bd-desktops/gnome3.desktop	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/y880fcvp5zhkv0rkzz7zp4y4lm0vbaj4-desktops/gnome3.desktop	1970-01-01 01:00:01.000000000 +0100
@@ -1,8 +1,8 @@
 [Desktop Entry]
 Version=1.0
 Type=XSession
-TryExec=/nix/store/2cnrlv8sj257fgi7qzqq8idl374vzsv7-xsession
-Exec=/nix/store/2cnrlv8sj257fgi7qzqq8idl374vzsv7-xsession "gnome3"
+TryExec=/nix/store/6f6hzwnwqxzhawix6mi491d1rhcf7v6w-xsession
+Exec=/nix/store/6f6hzwnwqxzhawix6mi491d1rhcf7v6w-xsession "gnome3"
 X-GDM-BypassXsession=true
 Name=gnome3
 Comment=
```
And xsession changes because `system path` changes:

```diff
--- /nix/store/6f6hzwnwqxzhawix6mi491d1rhcf7v6w-xsession	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/2cnrlv8sj257fgi7qzqq8idl374vzsv7-xsession	1970-01-01 01:00:01.000000000 +0100
@@ -118,10 +118,10 @@
 case "$desktopManager" in
   (gnome3)
   # Set GTK_DATA_PREFIX so that GTK+ can find the themes
-export GTK_DATA_PREFIX=/nix/store/kzrhd14h4xzrzd77hlfdkvbdqai4pp49-system-path
+export GTK_DATA_PREFIX=/nix/store/r045cg3za3lnskbys0k0kjajkpmdbfc0-system-path
 
 # find theme engines
-export GTK_PATH=/nix/store/kzrhd14h4xzrzd77hlfdkvbdqai4pp49-system-path/lib/gtk-3.0:/nix/store/kzrhd14h4xzrzd77hlfdkvbdqai4pp49-system-path/lib/gtk-2.0
+export GTK_PATH=/nix/store/r045cg3za3lnskbys0k0kjajkpmdbfc0-system-path/lib/gtk-3.0:/nix/store/r045cg3za3lnskbys0k0kjajkpmdbfc0-system-path/lib/gtk-2.0
 
 export XDG_MENU_PREFIX=gnome
 
@@ -150,10 +150,10 @@
 export XDG_DATA_DIRS=/nix/store/77x2b46wr1sgcy7iwijj81bp1ggp51x8-nixos-gsettings-desktop-schemas/share/gsettings-schemas/nixos-gsettings-overrides${XDG_DATA_DIRS:+:}$XDG_DATA_DIRS
 
 # Let nautilus find extensions
-export NAUTILUS_EXTENSION_DIR=/nix/store/kzrhd14h4xzrzd77hlfdkvbdqai4pp49-system-path/lib/nautilus/extensions-3.0/
+export NAUTILUS_EXTENSION_DIR=/nix/store/r045cg3za3lnskbys0k0kjajkpmdbfc0-system-path/lib/nautilus/extensions-3.0/
 
 # Find the mouse
-export XCURSOR_PATH=~/.icons:/nix/store/kzrhd14h4xzrzd77hlfdkvbdqai4pp49-system-path/share/icons
+export XCURSOR_PATH=~/.icons:/nix/store/r045cg3za3lnskbys0k0kjajkpmdbfc0-system-path/share/icons
 
 # Update user dirs as described in http://freedesktop.org/wiki/Software/xdg-user-dirs/
 /nix/store/h5wn2vl4vfnzsbq0w2zyrrdkmmgigy66-xdg-user-dirs-0.15/bin/xdg-user-dirs-update
```

i.e. because of the use of `config.system.path` in  https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/gnome3.nix

I'm not sure how to solve this. To me it sounds like either GDM should be able to reload config from a new place (which could be a security problem considering it runs pam modules) or we should be more careful about using `config.system.path`?
