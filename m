From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK themes and icons can be selected, but not loading.
Date: Sat, 24 Jun 2017 22:23:32 +0000
Message-ID: <13537.c310869393@nixpkgs.nixlore.dev>
In-Reply-To: <13537@nixpkgs.nixlore.dev>
References: <13537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13537#issuecomment-310869393
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that something similar is happening to me with

```
$ nixos-version
17.03.1395.9b948ea439 (Gorilla)

$ nix-env --version
nix-env (Nix) 1.11.11
```

I use `lxappearance` to select the theme. To have it show widget and icon themes installed with `nix-env` I had to symlink ~~`~/.nix-profile/share/icons` and~~ `~/.nix-profile/share/themes` to ~~`~/.icons` and~~ `~/.themes` ~~respectively~~. However, the changes are not saved.

Normally `lxappearance` saves its settings to `~/.gtkrc-2.0`, but nothing happens for me (even when I manually create that file and make it world-writeable).

EDIT: `icons` does not need to be symlinked, but `themes` does.
