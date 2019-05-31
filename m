From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python.pkgs.pip: 19.0.3 -> 19.1.1
Date: Fri, 31 May 2019 15:16:48 +0000
Message-ID: <62316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62316
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Remove pip version warning when installing packages. I know this will cause a lot of rebuilds, sorry.

Building tensorflow from scratch, and haven't hit any issues.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
```
$ nix path-info -Sh /nix/store/vcdwhk6w6syjx3hwb4ifkqcrsp4w7h3j-python3.5-pip-19.1.1
/nix/store/vcdwhk6w6syjx3hwb4ifkqcrsp4w7h3j-python3.5-pip-19.1.1         102.0M
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62316
base-commit: 92c881b6db40dc97551618f35b6d3eae150eafad
