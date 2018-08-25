From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/munin: fix non-deterministic failure
Date: Sat, 25 Aug 2018 12:38:58 +0000
Message-ID: <45622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45622
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The test failed (non-deterministically) on [hydra](https://hydra.nixos.org/build/80234566) due to a timing issue: the node wasn't listening yet when `munin-cron` service was started.

To make the test more reliable:

- wait for node to listen on its port before starting munin-cron
- increase timeout for munin-cron startup to prevent failure under high load
- disable a failing plugin to remove irrelevant error messages

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45622
base-commit: b74dc6f0f0211860731d31d508027b6d31a342a8
