From: "gcerar" <gcerar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issue with Numix icons
Date: Wed, 25 Nov 2015 11:02:28 +0000
Message-ID: <11259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11259
X-GitHub-Login: gcerar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have installed Numix theme `numix-gtk-theme` and numix icon sets `numix-icon-theme` and `numix-icon-theme-circle`. When I wanted to change xfce's appearance selecting one of those sets, gtk always displays default icon set. (restarting, clearing ~/.cache/xfce or deleting ~/.gtkrc-2.0 or settings.ini, etc. didn't help) Changing to numix gtk theme has no issues.

At first I assumed it is missing path or gtk icon cache problem. I removed both icon sets.  Put icons directly from designer's git into ~/.icons directory as I had on Gentoo and Ubuntu. Xfce alerts be about missing gtk icon cache (yellow triangle in appearance menu). I executed `gtk-update-icon-cache` command on each of icon sets directory. Still not showing desired icons.

I'm blindly guessing the problem is in `gtk-update-icon-cache` or maybe my config simply missing some package to handle those icons. Can't figure it out. Does anyone know how to debug those kind of issues?

Using NixOS stable 15.09. Tried unstable yesterday, same result.

[nixos config](https://github.com/GCerar/nixos-config/blob/master/proteus.nix), other things I tried are in comments
[gtk2 config](https://github.com/GCerar/home-config/blob/master/.gtkrc-2.0)
[gtk3 config](https://github.com/GCerar/home-config/blob/master/.config/gtk-3.0/settings.ini)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11259
