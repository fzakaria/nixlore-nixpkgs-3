From: "Nimor111" <Nimor111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zathura can't be installed on MacOS
Date: Wed, 13 Nov 2019 12:05:30 +0000
Message-ID: <73337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73337
X-GitHub-Login: Nimor111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to install zathura on MacOS I get the following error:
```
error: Package ‘xvfb-run’ in /nix/store/m19brq7c37h06szvgb9ij5dv6wrra9pz-nixpkgs-20.03pre201327.6b0843d7e15/nixpkgs/pkgs/tools/misc/xvfb-run/default.nix:12 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```
A quick search in the package website shows that zathura is supported on this platform ( https://nixos.org/nixos/packages.html?channel=nixpkgs-unstable&query=zathura )

When running with unsupported system packages enabled, `xvfb-run` fails to build: 
```
...
/nix/store/q46hwrv26b9f1yvvdsdv5g4lj5ws7px9-xvfb-run/bin/.xvfb-run-wrapped: line 159: mcookie: command not found
builder for '/nix/store/d1k8rb1pdmkjjd55r18x7b2s7cfikf8n-girara-0.3.3.drv' failed with exit code 127
...
``` 

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -i zathura-with-plugins` for the first error
2. `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-env -i -v zathura-with-plugins` for the second one.

**Expected behavior**
Zathura to be installed on my system with nix.

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels($USER): `"nixpkgs-20.03pre201327.6b0843d7e15, nixpkgs-darwin-19.03pre173651.ca6b6595392"`
 - nixpkgs: `/Users/$USER/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73337
