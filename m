From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not import the zenmapGUI.App module: 'No module named gtk'.
Date: Tue, 21 Jan 2020 21:01:24 +0000
Message-ID: <78211.c576879588@nixpkgs.nixlore.dev>
In-Reply-To: <78211@nixpkgs.nixlore.dev>
References: <78211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78211#issuecomment-576879588
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works on unstable:

```
[davidak@X230:~]$ nix run -f channel:nixos-unstable nmap_graphical
[152 copied (722.9 MiB), 175.9 MiB DL]

[davidak@X230:~]$ zenmap 

(zenmap:13020): Gtk-WARNING **: 22:00:01.017: GTK+ module /run/current-system/sw/lib/gtk-3.0/modules/libpantheon-filechooser-module.so cannot be loaded.
GTK+ 2.x symbols detected. Using GTK+ 2.x and GTK+ 3 in the same process is not supported.
Gtk-Message: 22:00:01.017: Failed to load module "pantheon-filechooser-module"

(zenmap:13020): Gtk-WARNING **: 22:00:01.022: Unable to locate theme engine in module_path: "murrine",
...
```
