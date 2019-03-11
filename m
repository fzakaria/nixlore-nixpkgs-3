From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pytorch doesn't build on unstable channel
Date: Mon, 11 Mar 2019 17:43:24 +0000
Message-ID: <57420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57420
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

python37Packages.pytorch don't build on the unstable channel (I think the problem comes from ```which```, which should be a ```nativeBuildInput```). I tried to build it with ```nix-build -A python37Packages.pytorch``` on the master branch, and everything seems fine here.

Is it possible to backporting it ?

### Steps to reproduce

```nix-env -i python3.7-pytorch```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.105, NixOS, 19.09pre172038.5d3fd3674a6 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(kjuvi): `""`
 - channels(root): `"nixos-19.09pre172038.5d3fd3674a6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57420
