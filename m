From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Merge container configurations correctly.
Date: Fri, 29 Jul 2016 11:29:36 +0000
Message-ID: <17365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17365
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An issue arises with container configuration when one defines multiples times the same sub-option, or tries to merge two configuration sets.

For example, only the second extraHost is taken into account in the following setup:
``` nix
{ lib, ... }:
{
    containers.test-1.config = let
        cfg1 = {
            networking.extraHosts = ''
                10.10.10.10 bla1
            '';
        };
        cfg2 = {
            networking.extraHosts = ''
                11.11.11.11 bla2
            '';
        };
    in lib.mkMerge [
        cfg1
        cfg2
    ];
}
```
```
$ export NIXOS_CONFIG=/above/file.nix
$ nix-instantiate "<nixpkgs/nixos>" -A config.containers.test-1.config.networking.extraHosts --eval
"11.11.11.11 bla2\n"
$ # whoops ;-)
```
This arises because `config.containers.<name>.config` has no type, and the merge defaults to a dumb `//` of the two attributes sets.

This pull request moves eval-config.nix earlier in the evaluation process.
This way, eval-config.nix is used to merge configuration settings according to their expected (top-level) definition.

I would love input from @shlevy and @nbp as it seems related to comments they made in the module architecture.

@danbst, This is both an explanation of why your config did not work and a potential fix for your issue described in http://lists.science.uu.nl/pipermail/nix-dev/2016-July/thread.html#20989

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17365
base-commit: 5fbe282abd4d1f79bfa0963c37896c05e3e4c8e5
