From: "srp" <srp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium stable: 49.0.2623.110 -> 50.0.2661.102
Date: Sat, 14 May 2016 05:47:55 +0000
Message-ID: <15446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15446
X-GitHub-Login: srp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This addresses the following security fixes:
- High   CVE-2016-1667: Same origin bypass in DOM. Credit to
                       Mariusz Mlynski.
- High   CVE-2016-1668: Same origin bypass in Blink V8 bindings. Credit
                       to Mariusz Mlynski.
- High   CVE-2016-1669: Buffer overflow in V8. Credit to Choongwoo Han.
- Medium CVE-2016-1670: Race condition in loader. Credit to anonymous.
- Medium CVE-2016-1671: Directory traversal using the file scheme on
                       Android. Credit to Jann Horn.

See: http://googlechromereleases.blogspot.com/2016/05/stable-channel-update.html

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15446
base-commit: 3f0518ac4da155faaeb9b9fc3e81d11778f73448
