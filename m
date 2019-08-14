From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fmit: 1.1.14 -> 1.2.6
Date: Wed, 14 Aug 2019 18:02:42 +0000
Message-ID: <66633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66633
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fixing updates @r-ryantm  cannot

also, fixed executable about wrapping Qt

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @
```
[1 built, 0.0 MiB DL]
1 package were build:
fmit
```
The large increase is because Qt is now properly included in the closure.
```
$ nix path-info -Sh ./result
/nix/store/98vv44jpnymqmbx5b6galwg117dvg3l3-fmit-1.2.6   406.5M
$ nix path-info -Sh ./result
/nix/store/pg3f03yh62xrpz3zqz8q8l41n872j3x3-fmit-1.1.14  207.1M
```
previous execution error:
```
$ ./result/bin/fmit
Free Music Instrument Tuner (Version 1.1.14-)
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66633
base-commit: 29851a69d3f54a5c76ecf60e80a4382a609b1cc6
