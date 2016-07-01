From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Fri, 01 Jul 2016 19:35:42 +0000
Message-ID: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Resolves #6768 

Setting capabilities on programs is desirable over `setuid` because it improves the granularity of security. Nix wasn't able to support `setcap-wrappers` in the style of `setuid-wrappers` until recently when the Linux 4.4 kernel was added. Linux 4.3 included a capability named Ambient which enables a wrapper program to propagate its capabilities to an execv'ed program.

This PR adds support for setcap-wrappers (with notable improvements to the wrapper program over `setuid-wrapper.c`) and adds a conditional task that sets `ping` and `ping6` to be setcap wrapped if the kernel is at-least 4.3, if not then we default to the setuid behavior.
###### Things done
- [X] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [X] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`), NOTE: only tested ping and ping6
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I tested both a sub 4.3 kernel (it defaulted to the setuid'ed `ping` and `ping6`) and with a 4.4 kernel (it defaulted to setcap'ed `ping` and `ping6`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16654
base-commit: 486b9be579fc1f046671ddaf1157f084ba956bdd
