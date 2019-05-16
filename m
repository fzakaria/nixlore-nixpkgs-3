From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/mysql: don't run parts of mysqld.service as root
Date: Thu, 16 May 2019 12:13:53 +0000
Message-ID: <61589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61589
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also don't use `RuntimeDirectory=mysqld`, which translates to
`/run/mysqld`, which is `cfg.pidDir`, but only if `cfg.pidDir` isn't set
to something else.

Use `systemd.tmpfiles.rules` to create `dataDir` and `pidDir`, instead
of relying on the deprecated PermissionsStartOnly=yes [0][1] to setup
filesystem structure.

Also group some of the different steps together for better readability.

###### Motivation for this change
[0] https://github.com/systemd/systemd/pull/10802
[1] https://github.com/NixOS/nixpkgs/issues/53852

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61589
base-commit: 6c7586228c70ce119cef4209ee288d0a3316086f
