From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env not finding package phpfpm
Date: Wed, 16 Mar 2016 14:30:56 +0000
Message-ID: <13961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13961
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: `Linux nixos 3.18.26 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 i686 GNU/Linux`
- System: NixOS: `15.09.1113.23395c4 (Dingo)`
- Nix version: `nix-env (Nix) 1.10`
- Nixpkgs version: `"15.09.1113.23395c4"`
## Describe your issue here

I want to install **phpfpm** package with `nix-env -i` or `nox`. _(I've checked too that the 15.09 release contains the phpfpm.nix file.)_
### Expected result

Get php-fpm running
### Actual result

Both commands (nix-env and nox) are not finding the phpfpm.nix file merged on the repo.

1 - `nix-env -i phpfpm` results in `error: selector ‘phpfpm’ matches no derivations`
2 - `nox phpfpm` results in empty output
### Steps to reproduce

1 - `nix-env -i phpfpm`
2 - `nox phpfpm`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13961
