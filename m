From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] errbot: 5.2.0 -> 6.1.1
Date: Fri, 30 Aug 2019 17:10:52 +0000
Message-ID: <67781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67781
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fixing @r-ryantm  updates

Also:
- enabled tests

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @fpletz  @globin
```
nix-review pr 67781
...
[1 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/67781
1 package were build:
errbot
```
```
$ nix path-info -Sh ./result
/nix/store/j4w4z2pg2m50wzbmfqfc94lvqsmw1lwd-errbot-6.1.1         140.4M
$ nix path-info -Sh ./result
/nix/store/ijqcs0bygkpqipf1wgsfkspd0d256w02-errbot-5.2.0         132.5M
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67781
base-commit: 0f783bc7ca08766fef2d059093274051c097a6a9
