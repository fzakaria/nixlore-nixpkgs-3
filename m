From: "selaux" <selaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] selendroid: fix selendroid-selenium and 0.11.0 -> 0.17.0
Date: Sun, 15 Oct 2017 11:56:00 +0000
Message-ID: <30430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30430
X-GitHub-Login: selaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I unfortunately tested the wrong executable in https://github.com/NixOS/nixpkgs/pull/30186. The `selendroid-selenium` executable was broken indeed. Because I couldn't find any docs, I tested the version before the selenium update. This one was broken as well, so it seems that this was broken some time ago. My best guess at what it was supposed to do is [this](http://selendroid.io/scale.html) docs session about scaling selendroid, so I made it start a selendroid hub.

I also updated the version along the way.

###### Things done

- Changed `selendroid-selenium` to start a selendroid hub
- Tested both standalone as well as grid configuration by running a simple test

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30430
base-commit: 5a21efdcdf7c3f4349192036e661247e2cd07916
