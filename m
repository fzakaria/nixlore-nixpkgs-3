From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] jasper: mark as vulnerable
Date: Sun, 17 Nov 2019 22:28:57 +0000
Message-ID: <73586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73586
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The JPEG2000 library `jasper` has many unfixed CVEs. See previous discussion in #57681
Vuln roundups: #57148, #55388 and many more before. Also [Debian sec tracker](https://security-tracker.debian.org/tracker/source-package/jasper) for it.
v2.0.16 could have fixed a small subset of known CVEs but many are still open and upstream seems dead. At this point, Debian/Ubuntu, Gentoo and NetBSD removed `jasper` entirely. OpenSuSE should do it too.
An [upstream issue](https://github.com/mdadams/jasper/issues/208) by an OpenSuSE maintainer sums up the situation. On DigiKam bug tracker an interested party also [shared informations](https://bugs.kde.org/show_bug.cgi?id=364231#c4) showing that `jasper` is barely on life support.

So I replaced `jasper` with `openjpeg` whenever possible, otherwise I disabled JPEG2000 support by default.

OpenCV situation is a little bit different because it disables jasper by default (since 3.4.6/4.1.0) and requires a deliberate runtime option to use it. See https://github.com/opencv/opencv/issues/14058
But since `jasper` will fail to eval because of `meta.knownVulnerabilities` it will prevent opencv from building. ~~Will turn it off by default in opencv too tomorrow~~ Done

I don't think we will _need_ to backport this given that open CVEs in jasper are mostly memory mgmt issues (low to medium severity) and that exploitability remains unknown.
But this goes in the direction of deprecating `jasper`. Hopefully by the time we release 20.03 digikam, gdk-pixbuf & co would have switched to using openjpeg instead.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @pSub @andir

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73586
base-commit: 68f06e44382bd925dd23bed99b82738db255b30f
