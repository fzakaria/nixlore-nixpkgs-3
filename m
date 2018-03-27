From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Tarsnap: add symlink options and a restore service
Date: Tue, 27 Mar 2018 00:18:50 +0000
Message-ID: <37897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37897
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Improvements to the tarsnap module

###### Things done
The options are:

* `exclusiveSymlinks` will set `-H`.
* `followSymlinks` will set `-L`.

The restore service is a mirror of the archive service, but does not ever run
automatically. It serves as a known interface to restore the last archive
(`systemctl start tarsnap-restore-foo`), as well as providing a hook via
`postStart` to run service-specific post-restore logic, such as loading
a database dump.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37897
base-commit: adaa9d93488c7fc1fee020899cb08ce2f899c94b
