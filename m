From: "scode" <scode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: asciidoctor fails to install
Date: Wed, 18 Apr 2018 05:09:00 +0000
Message-ID: <39098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39098
X-GitHub-Login: scode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After a `nix-channel update --nixpkgs` today, asciidoctor fails to install:
```
building '/nix/store/6mkw1jif8rzm3798hg4164qfzgqkbm1d-user-environment.drv'...
error: getting status of '/nix/store/158aqwxd4vpwmvbkhj3wajp6hm5gqlmz-asciidoctor-1.5.6.2/bin/asciidoctor-mathematical': No such file or directory
builder for '/nix/store/6mkw1jif8rzm3798hg4164qfzgqkbm1d-user-environment.drv' failed with exit code 1
error: build of '/nix/store/6mkw1jif8rzm3798hg4164qfzgqkbm1d-user-environment.drv' failed
```
I am afraid I have not spent time debugging, but this seemed worth reporting since the installation process itself fails which seems like it might be an infrastructure issue rather than a bug in the package?

### Steps to reproduce

Ubuntu 17.10:

**WARNING** removes any other packages (just to show it happens regardless of other packages installed):
```
 nix-env -f '<nixpkgs>' -r -iA nix -A asciidoctor 
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.0-38-generic, Ubuntu, 17.10 (Artful Aardvark)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(scode): `"nixpkgs-18.09pre137305.d91caac6c3e"`
 - nixpkgs: `/home/scode/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39098
