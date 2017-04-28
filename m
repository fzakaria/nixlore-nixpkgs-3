From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xen service: fix xen-bridge not setting the configured netmask
Date: Fri, 28 Apr 2017 08:00:36 +0000
Message-ID: <25281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25281
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `xen-bridge` service accepts the option `prefixLength`, but does not
use it to set the actual netmask on the bridge. This commit makes
it set the correct netmask.

###### Motivation for this change

As mentioned in #24588, the `xen-bridge` service does not set the correct netmask on the bridge interface when the `prefixLength` option is used. Instead, the default netmask for the network class seems to be set.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25281
base-commit: 7f3b857d0d08c5e7d8d0ecdb2a53f06cc48a9cdf
