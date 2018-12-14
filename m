From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] polyglot: init at 0.5.18
Date: Fri, 14 Dec 2018 04:09:19 +0000
Message-ID: <51985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51985
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[polyglot](https://github.com/vmchale/polyglot) is an 'industry'-leading source code line counting tool written in ATS.

###### Notes
* Once #44887 is done and merged, we will want to switch to building with `ats-pkg` instead of downloading binaries.
* It's possible this doesn't work for all architectures that have prebuilt binaries available yet, since I wasn't sure how to check what the possible system strings on other platforms are and if there need to be any other adaptations beyond those already existent (which are taken from [the install script](https://github.com/vmchale/polyglot/blob/master/bash/install.sh)).

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51985
base-commit: 23ebff30a35f638456052f2db4163962b0db56eb
