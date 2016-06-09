From: "srp" <srp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: Update to latest stable, beta, and dev channels
Date: Thu, 09 Jun 2016 20:01:27 +0000
Message-ID: <16099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16099
X-GitHub-Login: srp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This addresses 15 security fixes, including:
- High   CVE-2015-1696: Cross-origin bypass in Extension bindings. Credit to
                       anonymous.
- High   CVE-2015-1697: Cross-origin bypass in Blink. Credit to Mariusz
                       Mlynski.
- Medium CVE-2016-1698: Information leak in Extension bindings. Credit to
                       Rob Wu.
- Medium CVE-2016-1699: Parameter sanitization failure in DevTools. Credit
                       to Gregory Panakkal.
- Medium CVE-2016-1700: Use-after-free in Extensions. Credit to Rob Wu.
- Medium CVE-2016-1701: Use-after-free in Autofill. Credit to Rob Wu.
- Medium CVE-2016-1702: Out-of-bounds read in Skia. Credit to cloudfuzzer.

See: http://googlechromereleases.blogspot.com/2016/06/stable-channel-update.html

---

This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/16099)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16099
base-commit: b3832e62880a212fc39272c395bb9d85e90ed544
