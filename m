From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nikola don't build on darwin
Date: Sun, 26 Nov 2017 23:04:25 +0000
Message-ID: <32087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32087
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
inotify is not available on macosx-10.6-x86_64
builder for ‘/nix/store/akyf9rci6lwhd17gi7ylmf4swjpjr517-python3.6-pyinotify-0.9.6.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/yq23rpc2shvzghgrbajz8c1lgzi5avnr-doit-0.30.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/1mf17sy7cr4knrl0hlhb0p5ja2z54pap-python3.6-Nikola-7.8.10.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/1mf17sy7cr4knrl0hlhb0p5ja2z54pap-python3.6-Nikola-7.8.10.drv’ failed
```

cc @jluttine

### Steps to reproduce

1. set `allowBroken = true;`
2. `nix-env -i python3.6-Nikola-7.8.10`

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 14.5.0, macOS 10.10.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.13`
 - channels(davidak): `"nixpkgs-18.03pre121255.45a85eaceb"`
 - channels(root): `"nixpkgs-17.09pre111402.998a0e818e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32087
