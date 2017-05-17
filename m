From: "shosti" <shosti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk+ 2 doesn't recognize default themes
Date: Wed, 17 May 2017 20:17:06 +0000
Message-ID: <25838.c302219272@nixpkgs.nixlore.dev>
In-Reply-To: <25838@nixpkgs.nixlore.dev>
References: <25838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25838#issuecomment-302219272
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All installations for me are global, and I'm using xmonad (gnome isn't installed and I'd like to avoid installing it if possible). It looks like the themes don't end up in `/run/current-system/sw/share/themes/`:

```
~ $ echo $XDG_DATA_DIRS
/nix/store/wgghc6zvhc1jjy8h76czp6z16kg0qk3g-emacs-25.1/share:/nix/store/zp3zcinsx7d5fa6mc407pz1bndk7wl2v-gtk+3-3.22.8/share/gsettings-schemas/gtk+3-3.22.8:/nix/store/9755bvfhzln5yrbjnjarl6p5vczmsgnl-gsettings-desktop-schemas-3.22.0/share/gsettings-schemas/gsettings-desktop-schemas-3.22.0:/nix/store/wgghc6zvhc1jjy8h76czp6z16kg0qk3g-emacs-25.1/share:/nix/store/zp3zcinsx7d5fa6mc407pz1bndk7wl2v-gtk+3-3.22.8/share/gsettings-schemas/gtk+3-3.22.8:/nix/store/9755bvfhzln5yrbjnjarl6p5vczmsgnl-gsettings-desktop-schemas-3.22.0/share/gsettings-schemas/gsettings-desktop-schemas-3.22.0:/run/opengl-driver/share:/home/shosti/.nix-profile/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
~ $ echo $GTK_DATA_PREFIX
/nix/store/d0f84nizpwdj6aiss7051ixn0aqakqwh-system-path
~ $ ls /run/current-system/sw/share/themes/
~ $ 
```
