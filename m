From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] qcachegrind: fix build
Date: Sat, 03 Feb 2018 11:42:17 +0000
Message-ID: <34552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34552
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
qcachegrind doesn't build with anything newer than Qt5.9 with error:

Project ERROR: QCachegrind requires Qt 5.3 or greater

###### Things to do
The actual program still crashes, but the build works.

The build broke with 617c4f4220b6266e5b21341c8cef83431a217d4f, but the program did crash for the same reasons back then as well.

Now it crashes with error:
```
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Reinstalling the application may fix this problem.
fish: “./result/bin/qcachegrind --help” terminated by signal SIGABRT (Abort)
```
It seems to try to open the xcb plugin in loads of places except the right one:
```
stat("/home/etu/lib/qt-5.9/plugins/platforms/.", 0x7ffe04285880) = -1 ENOENT (No such file or directory)
stat("/run/wrappers/lib/qt-5.9/plugins/platforms/.", 0x7ffe04285880) = -1 ENOENT (No such file or directory)
stat("/etc/profiles/per-user/etu/lib/qt-5.9/plugins/platforms/.", 0x7ffe04285880) = -1 ENOENT (No such file or directory)
stat("/home/etu/.nix-profile/lib/qt-5.9/plugins/platforms/.", 0x7ffe04285880) = -1 ENOENT (No such file or directory)
stat("/nix/var/nix/profiles/default/lib/qt-5.9/plugins/platforms/.", 0x7ffe04285880) = -1 ENOENT (No such file or directory)
stat("/run/current-system/sw/lib/qt-5.9/plugins/platforms/.", 0x7ffe04285880) = -1 ENOENT (No such file or directory)
stat("/nix/store/vhy8wlpbbn18a0pvy98qw7dzvyab9q2b-qcachegrind-17.12.1/bin/platforms/.", 0x7ffe04285880) = -1 ENOENT (No such file or directory)
```
The right one would probably be one of the following:
```
/nix/store/3z2n4f5gs6vjyqxf4xxjjah9gai5vnjd-qtbase-5.9.3-bin/lib/qt-5.9/plugins/platforms/libqxcb.so
/nix/store/s4zphdm9ancaj0c7n0sdmfgk9xbgmpf3-qtbase-5.9.3-bin/lib/qt-5.9/plugins/platforms/libqxcb.so
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34552
base-commit: 8ee54334e9815637c0fe11de5da061acf0c4feae
