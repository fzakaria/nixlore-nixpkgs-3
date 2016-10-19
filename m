From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] systemd.timers: automatically convert string to list
Date: Wed, 19 Oct 2016 00:30:44 +0000
Message-ID: <19668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19668
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

488f0d9cb362342081ece69e6ef52cd4adf4fa5a introduced the possibility to set startAt to a list.
When we generate the timer units, we only check for `startOn != ""`.
Instead of checking for empty string and empty list, wrap strings automatically in a list and only check for empty list.

nix-optimise module was wrongly using optional instead of optionals on a list, causing another list wrapped around it.

Fixes #19610 

CC @NeQuissimus (bug report) @Profpatsch (introduced startAt as list)
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19668
base-commit: ba42683e9afd8f3195d2c9659bb5f9f368ea0560
