From: "srp" <srp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: Update to latest stable and beta channel
Date: Fri, 27 May 2016 16:43:29 +0000
Message-ID: <15762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15762
X-GitHub-Login: srp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Stable update for security fixes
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

Overview of updated versions:

stable: 50.0.2661.102 -> 51.0.2704.63
beta: 51.0.2704.47 -> 51.0.2704.63

I tried to update dev, but couldn't get it to compile, it was failing
with a "'isnan' was not declared in this scope.

As far as I can tell, at the moment the beta and stable channels are
on the same version.

The stable update addresses the following security issues:
- High   CVE-2016-1672: Cross-origin bypass in extension bindings. Credit
                        to Mariusz Mlynski.
- High   CVE-2016-1673: Cross-origin bypass in Blink. Credit to Mariusz
                        Mlynski.
- High   CVE-2016-1674: Cross-origin bypass in extensions. Credit to Mariusz
                        Mlynski.
- High   CVE-2016-1675: Cross-origin bypass in Blink. Credit to Mariusz
                        Mlynski.
- High   CVE-2016-1676: Cross-origin bypass in extension bindings. Credit
                        to Rob Wu.
- Medium CVE-2016-1677: Type confusion in V8. Credit to Guang Gong of
                      Qihoo 360.
- High   CVE-2016-1678: Heap overflow in V8. Credit to Christian Holler.
- High   CVE-2016-1679: Heap use-after-free in V8 bindings. Credit to Rob Wu.
- High   CVE-2016-1680: Heap use-after-free in Skia. Credit to Atte Kettunen
                        of OUSPG.
- High   CVE-2016-1681: Heap overflow in PDFium. Credit to Aleksandar Nikolic
                        of Cisco Talos.
- Medium CVE-2016-1682: CSP bypass for ServiceWorker. Credit to
                        KingstonTime.
- Medium CVE-2016-1683: Out-of-bounds access in libxslt. Credit to Nicolas
                        Gregoire.
- Medium CVE-2016-1684: Integer overflow in libxslt. Credit to Nicolas
                        Gregoire.
- Medium CVE-2016-1685: Out-of-bounds read in PDFium. Credit to Ke Liu
                        of Tencent's Xuanwu LAB.
- Medium CVE-2016-1686: Out-of-bounds read in PDFium. Credit to Ke Liu
                        of Tencent's Xuanwu LAB.
- Medium CVE-2016-1687: Information leak in extensions. Credit to Rob Wu.
- Medium CVE-2016-1688: Out-of-bounds read in V8. Credit to Max Korenko.
- Medium CVE-2016-1689: Heap buffer overflow in media. Credit to Atte
                        Kettunen of OUSPG.
- Medium CVE-2016-1690: Heap use-after-free in Autofill. Credit to Rob Wu.
- Low    CVE-2016-1691: Heap buffer-overflow in Skia. Credit to Atte Kettunen
                        of OUSPG.
- Low    CVE-2016-1692: Limited cross-origin bypass in ServiceWorker. Credit
                        to Til Jasper Ullrich.
- Low    CVE-2016-1693: HTTP Download of Software Removal Tool. Credit to
                        Khalil Zhani.
- Low    CVE-2016-1694: HPKP pins removed on cache clearance. Credit to Ryan
                        Lester and Bryant Zadegan.

See: http://googlechromereleases.blogspot.com/2016/05/stable-channel-update_25.html

---

This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/15762)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15762
base-commit: 84f31ded3fb04998ff356de4244b782287cca955
