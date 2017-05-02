From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] draftsight: init at 2017-SP1
Date: Tue, 02 May 2017 15:04:51 +0000
Message-ID: <25441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25441
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I'm unaware of any other decent-quality CAD package in Nixpkgs. This adds a package for DraftSight, "a professional-grade 2D design and drafting solution that lets you create, edit, view and markup any kind of 2D drawing." from Dassault Systèmes that is basically a clone of AutoCAD.

It is available as a binary .deb package for Linux. This package jumps through the necessary hoops to make it run properly.

I know `requireFile` is frowned upon, but I don't know what else to do here. The package is ~500 MB and is available through clicking the license agreement, and while I could probably determine the actual URL and hotlink to it, that would involve bypassing the license agreement.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS _(N/A, package is Linux-only)_
   - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
  - `HelpGuide` segfaults at startup; this needs resolving. The main binary `DraftSight` runs, and the associated ones (like the crash reporter) appear to.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25441
base-commit: 436ece25b62353e5aa426242c2c796e94582071e
