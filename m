From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] proot: 20190510 -> 5.1.0
Date: Wed, 10 Jul 2019 21:01:34 +0000
Message-ID: <64605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64605
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[Fix repology entry](https://repology.org/project/proot/versions#nix_unstable). and update the package

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

$ nix path-info -Sh ./result
/nix/store/1gz638vyk1k8cmypj8zrflaj3yfg9jdy-proot-20190510        94.4M
$ nix path-info -Sh ./result
/nix/store/qzwdwjsqn9px5dfs8g5rrppqqjcnpppx-proot-5.1.0   94.1M
```
$ nix-review wip
...
[2 built, 14 copied (21.6 MiB), 4.4 MiB DL]
2 package were build:
proot udocker
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64605
base-commit: f5702549bc76705eba73ff350f3686f84fdc24eb
