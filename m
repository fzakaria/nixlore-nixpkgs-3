From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to nixos-rebuild from local copy of staging
Date: Mon, 26 Nov 2018 18:02:47 +0000
Message-ID: <51071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51071
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Following the instructions at https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages , I'm unable to `nixos-rebuild` using a local clone of nixpkgs on the `staging` branch. `master` works fine.

### Steps to reproduce
```
# git clone https://github.com/NixOS/nixpkgs.git
# cd nixpkgs
# git remote add upstream https://github.com/NixOS/nixpkgs.git
# git fetch upstream
# git checkout upstream/staging
# nixos-rebuild -I nixpkgs=/root/nixpkgs switch --show-trace
building Nix...
building the system configuration...
trace: version 19.03.git.dc8aca4 does not appear in name nixos-version
```

Full output: https://gist.github.com/cyounkins/4d8c4ced79742c47d01586078f00dbea

Seems related to this commit https://github.com/NixOS/nixpkgs/commit/320c9c10de8489604c459127079f59a3ef4d8475  @Synthetica9 ?

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.83, NixOS, 18.09.1420.5d4a1a3897e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1420.5d4a1a3897e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51071
