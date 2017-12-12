From: "manoj23" <manoj23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] davfs2: create user/group davfs2 if not specified in the configuration
Date: Tue, 12 Dec 2017 03:48:51 +0000
Message-ID: <32584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32584
X-GitHub-Login: manoj23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Add options:
  - enable
  - davUser (default: "davfs2")
  - davGroup (default: "davfs2)
* Add davfs2 user or group if they are not specified in the
configuration

###### Motivation for this change

cc @peti

pkgs.davfs2 does not work out-of-the-box because I need to add manually the user **davfs2** and the group **davfs2** for the daemon.
With this change, if the option davUser and davGroup are not specified, it will add the default required user and group.

I tested every possible configuration of davUser/davGroup and their impacts on the /etc/passwd and /etc/group.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32584
base-commit: 1354099daf98b7a1f79e6c41ce6bfda5c40177ae
