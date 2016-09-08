From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] networking.dhcpcd: Don't add to system closure when using networkd
Date: Thu, 08 Sep 2016 13:46:24 +0000
Message-ID: <18436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18436
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Even on systems that used networkd instead of dhcpcd, dhcpcd was added to the system closure. The networkd module only disabled the dhcpcd **systemd service** not the entire module.
This is an effort to reduce closure size for containers.

I don't override `networking.useDHCP` because that option should also be relevant on systems using networkd.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18436
base-commit: 75baee8523f62b75a0cf350a8360ce8f3e3c3695
