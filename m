From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/gitlab.nix: Unbreak config, still times out
Date: Mon, 06 Nov 2017 13:00:16 +0000
Message-ID: <31317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31317
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This partially fixes the Gitlab NixOS test. The module has had several required options added since the inception of this test, and they are now present. Gitlab also no longer serves on port 8080 on its own, but relies on a proxy-to-socket solution, which has also been added.

The test still times out even with extreme time limits on the gitlab service. The culprit is difficult to identify, but it should be possible to work on just that with this fix. I am able to run this on a libvirtd-deploy via nixops succesfully, so I am fairly confident that only the slowness in bundler/sidekiq needs to be addressed.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31317
base-commit: 2767a0e9e1eb61a235e40d89395d2bf26fcf5fb7
