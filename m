From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netsurf: broken functionality
Date: Wed, 23 Jan 2019 18:37:39 +0000
Message-ID: <54506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54506
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Get netsurf onto your machine and attempt to execute it, notice how it is broken. 

Specifically nothing happens, other than the terminal (ST in this case) displays a single `\`. Trying another terminal such as Kitty or the Linux console spews a sequence of characters onto the display. Neither behavior is correct.

### Steps to reproduce

```
$ nix-shell --pure -p netsurf.browser
$ netsurf https://www.google.com
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.16, NixOS, 19.03pre166987.bc41317e243 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre166987.bc41317e243"`
 - channels(sna): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54506
