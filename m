From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] frescobaldi: 3.0.0 -> 3.1
Date: Fri, 03 Jan 2020 16:05:03 +0000
Message-ID: <76889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76889
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Closes: #76847

3.0.0 does not work #76847 because it needs `wrapQtAppsHook`.

Also, [version 3.1](https://github.com/frescobaldi/frescobaldi/releases/tag/v3.1). is available, which replaces QtWebKit with QtWebEngine  #53079.

###### Things done
I modeled the changes after #66796, which fixed the same problem for anki. That change uses pyqtwebengine, so I decided to move frescobaldi to 3.1.

I do not really understand these lines:
```
  dontWrapQtApps = true;
  makeWrapperArgs = [
      "\${qtWrapperArgs[@]}"
  ];
```
Without `makeWrapperArgs ...`, startup fails with the same error as before,
```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
```
Without `dontWrapQtApps = true`, frescobaldi starts. But anki has this line, so, what is it needed for?

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers
cc @sepi

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76889
base-commit: e0470e11c7a02f9e6e70f5ec5e1d9470c742b396
