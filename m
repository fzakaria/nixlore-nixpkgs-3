From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rrdtool: 1.7.0 -> 1.7.1
Date: Wed, 06 Feb 2019 19:08:10 +0000
Message-ID: <55357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55357
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to latest release.

Bugfixes

    about 38949 assorted fixes for the windows build of rrdtool <Wolfgang Stöggl>
    fix many compile time warnings <Wolfgang Stöggl>
    Re-enable 0-width lines
    Include rrd_pdpcalc.pod in Makefile.am also <Peter Valdemar Mørch>
    Lots of spelling fixes for rrdtool source and documentation <Peter Valdemar Mørch>, <Jean-Michel Vourgère>, ,
    fix off by one issue in rrdtool xport output
    fix lua extension build
    fix python bindings , , , <Christian Kröger>
    fix multiple static variable issues in conflict with MT
    make translations actually work
    Fixed configure --enable / --disable options <Jaroslav Škarvada>
    rrd_daemon stability fixes
    fix tcl bindings
    do not call umask ever (not MT safe)

Features

    Multiline Titles , ,
    French translation <Jean-Michel Vourgère>
    Added support for --allow-shrink with --rigid flag (#843)
    Added SUSPEND/RESUME/SUSPENDALL/RESUMEALL commands for rrd_cached <
    include the daemon name in the error message

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55357
base-commit: 82efd22fbc6ab0acf69ad553832d79c9e51cd0e0
