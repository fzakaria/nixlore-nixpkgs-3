From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmuxp build fails due to broken dependencies kaptan and click
Date: Sun, 06 Jan 2019 10:31:50 +0000
Message-ID: <53492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53492
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
tmuxp doesn't build because kaptan has failing tests and the package click is too new for tmuxp.

I did a bit of digging and kaptan requires pytest 3.6.3 (exactly that) and that we don't have packaged anymore. So it may be worth skipping the tests there.

And the click package is version 7.0 and tmuxp requires <7.0.

Not really critical for me, but some people may use this package.

### Steps to reproduce
```
nix-build -A tmuxp
```
## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.13, NixOS, 19.03.git.eebd1a92637 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre165037.eebd1a92637, home-manager"`
 - nixpkgs: `/etc/nixos/nixpkgs`

cc @jgeerds

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53492
