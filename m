From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openldap: unable to use traditional config files on unstable
Date: Sun, 23 Oct 2016 11:55:39 +0000
Message-ID: <19794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19794
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

my openldap machine configured using the traditional config file can no longer be upgraded
### Steps to reproduce

set `/etc/nixos/configuration.nix` to
```
services.openldap.enable = true
services.openldap.extraConfig = ...
```
```
# nixos-rebuild switch
building Nix...
building the system configuration...
error: The option value `services.openldap.configDir' in `/home/kranium/git/github.com/womfoo/nixpkgs/nixos/modules/services/databases/openldap.nix' is not a path.
(use ‘--show-trace’ to show detailed location information)
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  17.03.git.a4e4384 (Gorilla)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "17.03pre94050.9b2fbb7"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19794
