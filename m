From: "tgharib" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam's "Steam Play" feature does not work on NixOS
Date: Wed, 22 Aug 2018 23:36:18 +0000
Message-ID: <45492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45492
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

For background info, Steam Play is Valve's new compatibility layer that allows you to run any Windows-only game as long as you have Steam installed. [Here](https://steamcommunity.com/games/221410/announcements/detail/1696055855739350561) is the announcement.

The feature partially works on NixOS. It allows you run a Windows game for about a minute but it eventually crashes with error `eventfd: Too many open files`. This issue is documented [here](https://github.com/ValveSoftware/Proton/issues/32) and is ultimately because the linux kernel is not configured to support enough file descriptors. Running `ulimit -Hn`, I get a result of 4096 file descriptors per process.

This is not the first time this issue has caused problems for NixOS. See https://github.com/NixOS/nix/issues/875 and https://github.com/NixOS/nixpkgs/issues/22454. For modules, I see [here](https://search.nix.gsc.io/?q=LimitNOFILE) that it is possible to increase the limit. Is this possible to do so on a per-package basis (for steam)? Or should this limit be increased globally for the entire distro?

### Steps to reproduce

1. Install steam
2. Try to run a windows-only game via Steam Play

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
[owner@Taha-Desktop-Linux:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.63, NixOS, 18.09pre149415.8395f9aa85e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(owner): `"nixos-18.09pre145524.2a8a5533d18, stable-18.03.132845.5e10df3982d"`
 - channels(root): `"nixos-18.09pre149415.8395f9aa85e, stable-18.03.133017.0e55dde2eaa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45492
