From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iso-image: make reproducible by not relying on mcopy's readdir
Date: Wed, 13 Mar 2019 02:22:56 +0000
Message-ID: <57559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57559
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://r13y.com/diff/a367e8e30543e46b5ba60b938d64758ec869a804cdfc4b741baa49a6787115bb-5e7bb023000e2db7a008918f0f7bb59a6f66d17fe4974a54ee7945e9cf9675d8.html

My investigation ended up in `mcopy`'s copying implementation relying on `readdir` order (file `unixdir.c`).

I'm not sure of the fix yet, as diffoscope raises a much bigger than expected diff. If someone knows the attribute path to one of our tests that exercises this code, I'll be happy to trigger an ofborg run.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57559
base-commit: c0f03051fa2ceea71b167b34e122c6e9cee51577
