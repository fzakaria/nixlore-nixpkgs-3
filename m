From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Make netcat-openbsd the default netcat
Date: Sun, 30 Oct 2016 01:01:43 +0000
Message-ID: <19982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19982
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See Issue #19411. 

TL;DR: netcat-gnu does neither support IPv6 nor unix sockets and is therefore not a good idea for a default netcat.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Fixed and tested compilation of all pkgs that depend on this change
  - [x] NixOS tests
    - [x] `nixos/tests/hibernate.nix`
    - [x] `nixos/tests/virtualbox.nix`
  - [x] playonlinux
  - [x] xfce4-sensors-plugin
  - [ ] `build-support/vm/windows`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I am open for suggestions on, how to test the windows vm build-support with GNU netcat.

---

A problem I see here is, that there is no standard deprecation process in nixpkgs (#15357). This change would certainly benefit from a `warnSemanticChange` which I proposed in this PR: #19315.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19982
base-commit: b65c443276322bbce688c89bca91b24900ec8626
