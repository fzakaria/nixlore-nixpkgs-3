From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.mpv: 0.1 -> 0.3.9
Date: Thu, 08 Aug 2019 23:03:54 +0000
Message-ID: <66351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66351
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
trying to close old tickets.

closes #29017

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
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @oxij
```
[1 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/66351
2 package were build:
python37Packages.mps-youtube python37Packages.mpv
```
both have large multimedia dependencies, the large size is expected.
```
[nix-shell:~/.cache/nix-review/pr-66351]$ nix path-info -Sh ./results/python37Packages.mpv
/nix/store/gymggqpcgkkk4qa3a9ic5x29mp8s8dbl-python3.7-mpv-0.3.9  271.2M

[nix-shell:~/.cache/nix-review/pr-66351]$ nix path-info -Sh ./results/python37Packages.mps-youtube
/nix/store/x25dq78m7zmm5bp9586rjnz9m7hmcv4s-python3.7-mps-youtube-0.2.8  231.5M
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66351
base-commit: 4ff9a48398f1e3ebf8e6ea315b326f66bfd6ae0e
