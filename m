From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell fails with "Argument list too long" for an npm package
Date: Sat, 15 Oct 2016 15:56:56 +0000
Message-ID: <19581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19581
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I try to build `nodePackages.eslint` on master branch everything goes fine. Running nix-shell for the same package fails with message: 

```
Can't exec "bash": Argument list too long at /run/current-system/sw/bin/nix-shell line 309.
Died at /run/current-system/sw/bin/nix-shell line 310.
```
### Steps to reproduce

```
nix-build -A nodePackages.eslint  ~/path/to/nixpkgs # ok
nix-shell -A nodePackages.eslint  ~/path/to/nixpkgs # errored
```
## Technical details
- System: nixos-version: 16.09.git.f4d07ac (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "15.09.1076.9220f03"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19581
