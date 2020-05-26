From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pick-colour-picker: icon missing
Date: Tue, 26 May 2020 15:08:13 +0000
Message-ID: <78484.c634085242@nixpkgs.nixlore.dev>
In-Reply-To: <78484@nixpkgs.nixlore.dev>
References: <78484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78484#issuecomment-634085242
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it should also work with nix run.

I agree, sounds like it's wrapping related - on my system:

```
$ echo $XDG_DATA_DIRS | sed 's/:/\n/g'
/nix/store/hypvzdxqbdkc2bilp42ldbk1a9xk04h5-gtk+3-3.24.20/share/gsettings-schemas/gtk+3-3.24.20
/nix/store/vhc7j53yqsvrr35whr178bh7spxpan6n-gsettings-desktop-schemas-3.36.1/share/gsettings-schemas/gsettings-desktop-schemas-3.36.1
/home/doron/.local/share/flatpak/exports/share
/var/lib/flatpak/exports/share
/home/doron/.nix-profile/share
/etc/profiles/per-user/doron/share
/nix/var/nix/profiles/default/share
/run/current-system/sw/share
```

And in `/run/current-system/sw/share`, I have:

```
$ ls -l /run/current-system/sw/share/icons
total 12
lrwxrwxrwx 1 root root  89 Jan  1  1970 Adwaita -> /nix/store/r0j7nv84y8dvnk52xxkv0iyrkrdn5wnh-adwaita-icon-theme-3.36.1/share/icons/Adwaita
lrwxrwxrwx 1 root root  82 Jan  1  1970 breeze -> /nix/store/zjcbpvqamdvwfa3cggzdy3h7x0n3xsqz-breeze-icons-5.68.0/share/icons/breeze
lrwxrwxrwx 1 root root  87 Jan  1  1970 breeze-dark -> /nix/store/zjcbpvqamdvwfa3cggzdy3h7x0n3xsqz-breeze-icons-5.68.0/share/icons/breeze-dark
dr-xr-xr-x 1 root root 250 Jan  1  1970 hicolor
dr-xr-xr-x 1 root root  62 Jan  1  1970 locolor
dr-xr-xr-x 1 root root   0 Jan  1  1970 pdfsam-basic.svg
dr-xr-xr-x 1 root root  40 Jan  1  1970 scalable
```

So I suspect the icons are loaded from there. If we'd wrap pick-colour-picker properly we wouldn't encounter this, but that's impossible with our current wrapping methods, if you ask me. Anyway, I added this to my TODO for [my declarative wrappers enhancement](https://github.com/NixOS/nixpkgs/pull/85103) and I'll write an RFC someday for this, examplifying this issue.
