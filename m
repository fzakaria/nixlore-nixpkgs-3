From: "cryptix" <cryptix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systrayhelper: init at 0.0.3
Date: Mon, 03 Sep 2018 18:07:59 +0000
Message-ID: <45997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45997
X-GitHub-Login: cryptix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

systrayhelper offers a stdio json interface to create menu-items and send click events back over stdout.
It is used by some other applications I'd like to introduce to nixpkgs.

###### Things done

- [x] Tested using `nix.useSandbox` on my two nixos machines
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Questions:
* Is there a way to get the current date/time as a string? 

See `default.nix:19`, I'd like to do something like `-X main.date=$(date +%F)`

* Is meta.platform just informational?

I wasn't sure about restricting it. This should built on linux, darwin and possibly others where the libraries are available.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45997
base-commit: 39817f728b1bb1e539daf2fe5c5b364523a04405
