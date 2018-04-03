From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qbittorrent doesn't work
Date: Tue, 03 Apr 2018 10:27:04 +0000
Message-ID: <38376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38376
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`qbittorrent` cannot start.

### Steps to reproduce

Install `qbittorrent` by adding it to `users.users.<name?>.packages` list, i.e. making it available only to a specific user. Do rebuild, login as that user. Start `qbittorrent`. If you are as lucky as I'm it won't start. If you start it from a terminal, you'll see the following:
```
$ qbittorrent
This application failed to start because it could not find or load the Qt platform plugin "xcb" in "".

Reinstalling the application may fix this problem.
Aborted
```
## Technical details

* system: `"x86_64-linux"`
* host os: `Linux 4.9.85, NixOS, 17.09.3129.1dcd022f01b (Hummingbird)`
* multi-user?: `yes`
* sandbox: `no`
* version: `nix-env (Nix) 2.0pre5889_c287d731`
* channels(mark): `"nixpkgs-18.09pre132003.13e74a838db"`
* nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38376
