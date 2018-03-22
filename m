From: "ivan-tkatchev" <ivan-tkatchev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boost: Fix static library builds.
Date: Thu, 22 Mar 2018 12:55:05 +0000
Message-ID: <37621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37621
X-GitHub-Login: ivan-tkatchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Commit 76b590405a3e9211aecfc56126eb0dabddfd5e95 broke static library builds for boost.

It turns out that building boost with `runtime-link=static` and `link=static` cause cryptic errors.
The solution is to remove `runtime-link=static` from b2's command line.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37621
base-commit: 13fb4458c2e322d1efb39848285afc095e03bd01
