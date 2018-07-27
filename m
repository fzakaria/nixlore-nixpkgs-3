From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ejabberd: 18.01 -> 18.06
Date: Fri, 27 Jul 2018 17:55:18 +0000
Message-ID: <44158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44158
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Version 18.06 was released approximately a month ago, see [here](https://blog.process-one.net/ejabberd-18-06/) for a changelog.

Packaging wise ejabberd switched from imagemagick to eimp, somewhere between 18.01 and 18.06. Eimp loads libpng, libjpeg and libwebp at runtime. These were therefore added as dependencies and
the relevant binary was wrapped to be able to find them.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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

If you can contact me on IRC, this package works.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44158
base-commit: abcc849c9ef8587b97c35d23bf79b2400a69512a
