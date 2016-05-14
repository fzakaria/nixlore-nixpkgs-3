From: "srp" <srp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc: patch 2.23 for CVE-2016-3075, CVE-2016-1234, CVE-2016-3706
Date: Sat, 14 May 2016 06:48:23 +0000
Message-ID: <15447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15447
X-GitHub-Login: srp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This addresses the following security advisories:
- CVE-2016-3075: Stack overflow in _nss_dns_getnetbyname_r
- CVE-2016-1234: glob: buffer overflow with GLOB_ALTDIRFUNC due to incorrect
               NAME_MAX limit assumption
- CVE-2016-3706: getaddrinfo: stack overflow in hostent conversion

Patches cherry-picked from glibc's release/2.23/master branch.

The "glob-simplify-interface.patch" was a dependency for
"cve-2016-1234.patch".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15447
base-commit: 3f0518ac4da155faaeb9b9fc3e81d11778f73448
