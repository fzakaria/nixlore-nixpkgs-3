From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] smokeping: init at 2.6.11
Date: Mon, 18 Jul 2016 23:10:16 +0000
Message-ID: <17090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17090
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Smokeping is a handy service that uses some perl and rrdtool to get latency/loss information via various probes. Included here is the rest of the perl packaging for smokeping itself, a module, and a test to verify module and package defaults are working.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Includes a module for service setup and a test
to verify functionality of both service and pkg.

I didn't think about leaving the service/test/package commits separate when I rebased but I can part them back out if desired.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17090
base-commit: febcd39afa6dff017290d3c56b7c545c8e05659b
