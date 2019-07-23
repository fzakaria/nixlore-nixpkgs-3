From: "steshaw" <steshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linkchecker: 9.3.1 -> 9.4.0
Date: Tue, 23 Jul 2019 08:47:01 +0000
Message-ID: <65294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65294
X-GitHub-Login: steshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm new to contributing.

It seems I built in a sandbox as the default for `useSandbox` is true and I haven't disabled it. I tried setting it to true and nix-build didn't rebuild anything. I built using `nix-build . -A linkchecker` at the top of my nixpkgs checkout. I installed it into my profile with `nix-env -f . -iA linkchecker` and checked that the new 9.4.0 didn't crash for my use case (it works!).

I ran `nix-shell -p nix-review --run "nix-review wip"`. The exit code was 0.

Closure size checking:
```sh-session
$ git checkout --quiet linkchecker-9.4.0^1 # before
$ nix path-info -S -f . linkchecker
/nix/store/1mxxpbqxj44c10mf8hxr2x84fkv2ghkd-LinkChecker-9.3.1     127870528
$ git checkout --quiet linkchecker-9.4.0
$ nix path-info -S -f . linkchecker
/nix/store/zy2gl0wkaazs58qfcb7c55pyxb147m6d-linkchecker-9.4.0     114048152
```
Looks like it's smaller. I wrote [a little script to help](https://gist.github.com/steshaw/6e6e5e7115c4667930d06bf48ac7e836):
```sh-session
$ closure-size
/nix/store/1mxxpbqxj44c10mf8hxr2x84fkv2ghkd-LinkChecker-9.3.1     127870528
/nix/store/zy2gl0wkaazs58qfcb7c55pyxb147m6d-linkchecker-9.4.0     114048152
closure difference = -13822376
```
No warranties though, the script could be really wrong and overflow etc.

I grepped in `nixpkgs` didn't reveal any documentation to update. Could be wrong.

I searched for `linkchecker` in `nixos/tests` but didn't come up with anything.

Any help appreciated.

###### Motivation for this change

Version 9.3.1 was crashing.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65294
base-commit: 32c1c5cbe0dfef8b3d7ccc575fa3cb2193a020c6
