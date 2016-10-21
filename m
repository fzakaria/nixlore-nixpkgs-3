From: "mkawalec" <mkawalec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openconnect: use openconnect linked against gnutls by default
Date: Fri, 21 Oct 2016 12:29:21 +0000
Message-ID: <19752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19752
X-GitHub-Login: mkawalec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

OpenSSL Openconnect cannot connect to Juniper VPNs and fails with a nondescriptive message (`cannot establish SSL connection`). Gnutls-linked Openconnect doesn't have this bug and it's already used by Arch (https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/openconnect) and possibly other distros.
###### Things done

This is just a change of a default openconnect alias, so I haven't ran the tests. Should I?
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19752
base-commit: 80c2920925fc79ea02ba864b7324bbf7d2bc016d
