From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] yle-dl: 2.31 -> 20190614
Date: Wed, 28 Aug 2019 21:22:37 +0000
Message-ID: <67656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67656
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fixing @r-ryantm failed updates.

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

cc @dezgeg

closure mostly due to ffmpeg + python + php
```
$ nix path-info -Sh ./result
/nix/store/3dnbdkxvnb46f9p4zv71xjzvj1326imw-yle-dl-20190614      413.9M
```
```
[2 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/67656
3 package were build:
python27Packages.mini-amf python37Packages.mini-amf yle-dl
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67656
base-commit: cb7d0d226ebbd9eb08230138f7ffb87e5229370c
