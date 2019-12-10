From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mill: 0.5.2 -> 0.5.3
Date: Tue, 10 Dec 2019 07:37:46 +0000
Message-ID: <75423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75423
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

- [x ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ x] Ensured that relevant documentation is up to date
- [ x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @c0bw3b

I have added the MILL_VERSION variable, documented here:

* https://www.lihaoyi.com/mill/index.html

It seems there is an idiom around this script:

* https://github.com/lihaoyi/fastparse/blob/master/mill

I hope this avoids some of the downloading that occurs, and was mentioned in previous update.

I have also added `java` command to the paths, as it seems required for running some of the tests (I've only tested them on Lihaoyis own repositories that uses mill)

Besides this, I hope this should work without any issues.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75423
base-commit: 01370e4a4c5ced0a240c1a0ac5e9c2c09d1fba13
