From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: prefix PATH rather than replacing
Date: Wed, 22 May 2019 18:12:41 +0000
Message-ID: <61839.r240796336@nixpkgs.nixlore.dev>
In-Reply-To: <61839@nixpkgs.nixlore.dev>
References: <61839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61839#pullrequestreview-240796336
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a good idea, thanks for the PR.

Unfortunately the current solution doesn't work because `$PATH` is set to `/run/wrappers/bin:/usr/bin:/usr/sbin` before the wrapper for Android Studio will be called (see https://github.com/NixOS/nixpkgs/issues/29513#issuecomment-330215878 and [pkgs/build-support/build-fhs-userenv/env.nix](https://github.com/NixOS/nixpkgs/blob/977d1d8413230bac31bb2b7ebb72ee30a3ca9d46/pkgs/build-support/build-fhs-userenv/env.nix)). You can e.g. verify this with the built-in terminal.

But what we could do is something like this (https://github.com/NixOS/nixpkgs/issues/29513#issuecomment-330215878):
> We could e.g. append /home/xyz/.nix-profile/bin ($HOME is set) and/or /run/current-system/sw/bin but AFAIK we can't keep the original $PATH without modifying buildFHSUserEnv.

The default `$PATH` on NixOS looks like this:
```
[michael@quorra:~]$ less /nix/store/62rf4xzq9slkc37g72hvvpxywhj9c83q-set-environment | grep " PATH="
export PATH="$HOME/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/etc/profiles/per-user/$USER/bin"
export PATH="/run/wrappers/bin:$PATH"
export PATH="$HOME/bin:$PATH"
```

Which we could replicate but then it wouldn't work on non-NixOS systems.

To make it work reasonably on both NixOS and non-NixOS systems it might make sense to append something like this to `$PATH`:
/home/$USER/.nix-profile/bin:/run/current-system/sw/bin:/usr/local/bin:/usr/bin:/bin

To cover the most important paths (note: maybe also `/nix/var/nix/profiles/default/bin` and/or `/etc/profiles/per-user/$USER/bin` - I haven't looked into that).
