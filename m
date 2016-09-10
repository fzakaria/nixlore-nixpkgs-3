From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/45] Replace Network-interfaces.target
Date: Sat, 10 Sep 2016 19:25:27 +0000
Message-ID: <18491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18491
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

**This is ready for review and test**

Systemd upstream provides 3 targets that should be used in services to allow ordering and dependencies for networking (network, network-pre, network-online)
Nixos adds at least network-interfaces.target to the list where it is not clear what it's purpose is.
To make network setup easier to understand for module developers this is an effor to get rid of the superfluous target.
This is a follow up on the removal of up-up.target and is not yet ready for merge.
~~I post this merely for early review and discussion (Hijacking an unrelated or was not a good idea in the first place)~~

~~Most~~ commits should be safe to merge ~~(getting closer to upstream stuff)~~

**Especially the changes to the scripted network interface setup should be reviewed with care** even though all networking tests passed with them.

~~See also https://github.com/joachifm/nixpkgs/tree/network-interfaces~~

Ping @joachifm 

Next steps:
- [x] Merge joachifm's branch
- [ ] Review all changes, especially the work on network-interfaces-scripted.nix
- [x] Cleanup the mess that accumulated in all these commits
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18491
base-commit: d2151a50be4ba58662a796c8d38f7f80dac61c2b
