From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install broken when nix1 is in PATH
Date: Fri, 23 Mar 2018 14:12:18 +0000
Message-ID: <37699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37699
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-install uses features exclusive to nix2 and is incompatible with `nixpkgs.nix1`.
Because nixos-install  runs the nix binaries provided by the user's environment, it fails when nix1 is in PATH,

Note that the definition of nixos-install tries to [explicitly pin down](https://github.com/NixOS/nixpkgs/blob/cb6f88ce5ea98998701e1d49690e294ab2613daa/nixos/modules/installer/tools/tools.nix#L24) the nix derivation, but this has no effect, because `nixos-install.sh` doesn't make use of the `nix` variable substitution.
But even if it worked as intended, it would still fail for nix configs with `nix.package = pkgs.nix1`.


### Steps to reproduce
```shell
nix-shell -p nix1 --run 'sudo nixos-install --closure /run/current-system --root $(mktemp -d) --no-root-passwd --no-bootloader'
````
Result:
```
error: unknown flag ‘--store’
```
(--store is only available in nix2)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37699
