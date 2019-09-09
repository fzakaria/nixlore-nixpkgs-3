From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rappel: unstable-2019-07-08 -> unstable-2019-09-09
Date: Mon, 09 Sep 2019 20:38:31 +0000
Message-ID: <68379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68379
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
follow up to #68282

my linting PR got merged, https://github.com/yrp604/rappel/pull/19

essentially, this just turns down the warnings that gcc7 produces when built with -Wpedantic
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

cc @Pamplemousse
```
$ nix path-info -Sh ./result
/nix/store/qg4szna1xqydaxn2vxd7yjl0hggh84hz-rappel-unstable-2019-07-08    33.9M
$ nix path-info -Sh ./result
/nix/store/p024r8w4wwhgkzrfy3zl52cg8xm2ak2v-rappel-unstable-2019-09-09    34.0M
```
```
[1 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/68379
1 package were build:
rappel
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68379
base-commit: 00d419c3624782e7a0e38440f61d51addbad2ed2
