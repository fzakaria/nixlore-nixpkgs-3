From: "other-mickk" <other-mickk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Double quoting in program wrappers
Date: Mon, 08 Jan 2018 19:36:24 +0000
Message-ID: <33625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33625
X-GitHub-Login: other-mickk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It appears a number of program wrappers exhibit some double quoting. Using Mercurial 4.3.2 from unstable as an example:

```bash
#! /nix/store/65l6hr8snf4v823f974k97jc65i7bhvf-bash-4.4-p12/bin/bash -e
export TK_LIBRARY='"/nix/store/gwzzcr61sk5arbi9vzh2c3pnz4k2z930-tk-8.6.6/lib/tk8.6"'
export HG='"/nix/store/6ji054br1di9iwm4md73gr8p12lvp60y-mercurial-4.3.2/bin/hg"'
export PATH='"/nix/store/gwzzcr61sk5arbi9vzh2c3pnz4k2z930-tk-8.6.6/bin"'${PATH:+':'}$PATH
exec -a "$0" "/nix/store/6ji054br1di9iwm4md73gr8p12lvp60y-mercurial-4.3.2/bin/.hg-wrapped"  "${extraFlagsArray[@]}" "$@"
```

Notice the `export HG='"…"'` pattern, which uses double quotes literally. As a result `"$HG"` does not point to the right place, which I assume is unintended. Beyond just Mercurial a naive, brute-force way to gauge the situation is to run e.g.:

```bash
grep "^export\s\+\w\+='\"" -rI /nix/store
```

which as you might expect is time consuming. `rg "^exports\s+\w+='\"" /nix/store` is a less time consuming alternative.

There are also wrappers which have `export FOO=""/path/to/thing""` as a pattern which is less disruptive but doesn’t look correct either.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.73, NixOS, 18.03pre124015.f59a0f7f1a6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(mickk): `""`
 - channels(root): `"nixos-18.03pre124015.f59a0f7f1a6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33625
