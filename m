From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rebuild causes sudo to be required to adjust screen brightness
Date: Wed, 23 Mar 2016 21:23:27 +0000
Message-ID: <14168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14168
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last two times that I've done a `sudo nix-channel --update` and `sudo nixos-rebuild-switch`, I end up in a state where I get this prompt every time I try to adjust screen brightness in Gnome 3:

> Authentication is needed to run `/nix/store/...-gnome-settings-daemon-3.18.2/libexec/gsd-backlight-helper' as the super user

It stays this way until the next time I log in, at which point I can again adjust screen brightness without root, as expected.

Version info:
```
> uname -a
Linux renzo 4.4.4 #1-NixOS SMP Thu Mar 3 23:10:04 UTC 2016 x86_64 GNU/Linux
> nixos-version
16.09pre78286.0bf8a1a (Emu)
> nix-env --version
nix-env (Nix) 1.11.2
> nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09pre78848.9549257"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14168
