From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixops broken in master
Date: Thu, 15 Nov 2018 18:20:02 +0000
Message-ID: <50419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50419
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/NixOS/nixpkgs/pull/47684 added a `pkgs` argument which is not passed in nixops: https://github.com/NixOS/nixops/blob/master/nix/eval-machine-info.nix#L9

This results in the following failure:
```
error: anonymous function at /home/joerg/git/nixpkgs/nixos/lib/testing.nix:1:1 called without required argument 'pkgs', at /home/joerg/git/nixops/nix/eval-machine-info.nix:9:6
error: evaluation of the deployment specification failed
```
### Steps to reproduce
```console
$ nixops deploy -d <any-deployment>
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.80, NixOS, 19.03.git.b43a02a (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nur"`
 - channels(joerg): `"home-manager"`
 - nixpkgs: `/home/joerg/git/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50419
