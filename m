From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: Add support for burp client/server services
Date: Wed, 18 Oct 2017 21:26:21 +0000
Message-ID: <30553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30553
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
BURP is currently available in nixpkgs but provides no services

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
The client service has been tested locally with success.
The server service has not been tested yet.

Aspects pending a better solution:
- [x] burp client rewrites the config file (burp.conf) with information obtained from the server on first connection. This is true even if no change is introduced. Reported upstream: https://github.com/grke/burp/issues/620
- [x] a workaround is in place that copies `burp.conf` from `/nix/store` to `/var/lib/burp`.

PS: This is my first attempt at writing a nixos module so any additional feedback is welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30553
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
