From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dropbox-cli: shebang is not modified by patchShebangs
Date: Sun, 07 Apr 2019 12:19:45 +0000
Message-ID: <59110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59110
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`dropbox-cli`'s script looks not modified by patchShebangs.

### Steps to reproduce
```sh
> nix build -f '<nixpkgs>' dropbox-cli
> head -n1 result/bin/dropbox
#!/usr/bin/env python3
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.3, NixOS, 19.09pre174415.d956f2279b8 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre174415.d956f2279b8"`
 - channels(mnacamura): `"nixpkgs-19.09pre173720.d73f16d6767"`
 - nixpkgs: `/home/mnacamura/repos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59110
