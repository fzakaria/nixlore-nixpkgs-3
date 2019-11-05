From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cursor is too tiny on HiDPI displays
Date: Tue, 05 Nov 2019 01:34:31 +0000
Message-ID: <34603.c549624153@nixpkgs.nixlore.dev>
In-Reply-To: <34603@nixpkgs.nixlore.dev>
References: <34603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34603#issuecomment-549624153
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue as @asheshambasta  on Chrome and other Electron-based applications (VSCode for instance).
My cursor is also too tiny on Firefox as initially reported by @srid.

In my case, it only occurs on Sway when scaling is not `1`.  Whether I run Sway from a DM doesn't change anything.

I also cannot reproduce this on Gnome since AFAIK it doesn't support fractional scaling (and because I don't use it enough to have encountered this problem).

neofetch output
<pre>
OS: NixOS 19.09.941.27a5ddcf747 (Loris) x86_64
Host: 20L9001SUS ThinkPad T580
Kernel: 5.3.7
Uptime: 4 days, 1 hour, 47 minutes
Packages: 1434 (nix-system), 1601 (nix-user), 20 (flatpak)
Shell: zsh 5.7.1
Resolution: 2560x1440 @ 59.96Hz
WM: sway
Theme: Adwaita [GTK2/3]
Terminal: alacritty
CPU: Intel i7-8650U (8) @ 4.200GHz [49.0°on]
Memory: 9018MiB / 31840MiB (28%)
Battery0: 60% [Discharging]
Battery1: 5% [Unknown]
Locale: en_CA.UTF-8
</pre>

`nix-info`
<pre>
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.7, NixOS, 19.09.941.27a5ddcf747 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.941.27a5ddcf747"`
 - channels(nicolas): `"home-manager-19.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
</pre>

`swaymsg -t get_outputs --pretty | wl-copy`
<pre>
Output eDP-1 'Unknown 0x06D7 0x00000000' (focused)
  Current mode: 3840x2160 @ 59.997002 Hz
  Position: 0,0
  Scale factor: 1.500000
  Subpixel hinting: unknown
  Transform: normal
  Workspace: 2
  Available modes:
    3840x2160 @ 59.997002 Hz
</pre>
