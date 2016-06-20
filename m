From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] GnuTLS: 3.4.11 -> 3.4.13 / GnuTLS35: init -> 3.5.1
Date: Mon, 20 Jun 2016 12:52:48 +0000
Message-ID: <16360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16360
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

GnuTLS 3.5 is the new stable-next branch, which is appearing as a dependency. GnuTLS 3.4.13 is a bug fix release on the current stable branch, with security advisory GnuTLS-SA-2016-1 attached to it. 

Note that a new test for GnuTLS requires the use of netstat for both, which is part of nettools. Therefore this is added as a dependency on generic.nix.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16360
base-commit: 9c5588e99f269a889739434c33421182e867b282
