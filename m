From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nsd: 4.1.7 -> 4.1.9
Date: Tue, 03 May 2016 08:58:12 +0000
Message-ID: <15185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15185
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
# Features
- Fix #732: tcp-mss, outgoing-tcp-mss options for nsd.conf, patch from Daisuke Higashi.
- Fix #739: zonefile changes when mtime is small are detected on reload, if filesystem supports precision mtime values.
- RR type CSYNC (RFC7477) syntax is supported.
# Bugfixes
- Change the nsd.db file version because of nanosecond precision fix.
- take advantage of arc4random_uniform if available, patch from Loganaden Velvindron.
- Fix flto check for OSX clang.
- Define _DEFAULT_SOURCE with _BSD_SOURCE for glibc 2.20 on Linux.
- Fix #736: segfault during zone transfer.
- Fix #744: Fix that NSD replies for configured but unloaded zone with SERVFAIL, not REFUSED.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15185
base-commit: 66ff540ee6afc52c443296dbfdc7683e608399ea
