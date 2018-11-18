From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] cadence: fix wrong wrappings
Date: Sun, 18 Nov 2018 16:39:04 +0000
Message-ID: <50610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50610
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This fixes #48790

Some moduls of the Packages were automatically wrapped, but the problem is that not all of them need to be wrapped and there are some name mismatches. E.g. one Package is called `cadence-logs` in the binaries but `logs.py` in the shared folder (instead of `cadence-logs.py`). also `-` in the bin folder is `_` in the shared folder.

Just to point out, there needs more to be done to make this package really usable, I just don't know how to do the fixes:

- almost all binaries immediately stop with the error message that jack is either not installed or can't be connected to (no matter if jack runs or not). I think this is because they all need `libjack.so.0`. which somehow is not available (The file `share/cadence/src/jacklib.py` wants to load it).
 I tried to fix it by adding `libjack2` to the buildinputs, but it made no difference. If somebody can point out how I can add `libjack.so.0` to the path, I can add a fix in this pull request.
- most included tools try to import `dbus.mainloop.pyqt5` which seems to not exist in the `dbus-python` version available on nixos. E.g. the program `claudia`  stops immediately saying `DBus is not available`. I guess we need to build a package containing `dbus.mainloop.pyqt5` before we can fix this issue...

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50610
base-commit: 611ef594852768e9b98ad71a409444e39198e8bf
