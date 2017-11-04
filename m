From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nsjail: 2.1 -> 2.2
Date: Sat, 04 Nov 2017 19:07:03 +0000
Message-ID: <31257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31257
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixed the meta.license information
Version bump contains:

>     Works correctly with some archs which need aligned stack for clone (e.g. aarch64)
>     Enable CLONE_NEWCGROUP by default (can be disabled)
>     Added CTRL+\ (SIGQUIT) handler to show all connections
>     Create new dirs in /run/user/ first (instead of /tmp)
>     Unblock all signals prior to execve
>     Don't start new ns-init if CLONE_NEWPID is not requested
>     Support cgroup net_cls subsystem
>     Mount: better statvfs -> mount flags mapping

BTW, NixOS is the one distro providing a recent version of this tool  😹
https://repology.org/metapackage/nsjail/versions

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31257
base-commit: d594ca69fdbb9aaa96fcbebe6f817a0e86f165f7
