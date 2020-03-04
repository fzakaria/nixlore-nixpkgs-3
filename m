From: "int-index" <int-index@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] toggldesktop: take mkDerivation as input
Date: Wed, 04 Mar 2020 13:33:20 +0000
Message-ID: <81720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81720
X-GitHub-Login: int-index
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was investigating why `toggldesktop` wasn't working for me. Running it results in the following error:
```
$ QT_DEBUG_PLUGINS=1 toggldesktop
QFactoryLoader::QFactoryLoader() checking directory path "/run/wrappers/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/int-index/.nix-profile/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/etc/profiles/per-user/int-index/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/var/nix/profiles/default/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/current-system/sw/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/9527zk7zkwjxhpabkgd7b3q2anm8p6zd-toggldesktop-7.5.42-unwrapped/platforms" ...
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

[1]    29789 abort (core dumped)  QT_DEBUG_PLUGINS=1 toggldesktop
```
According to https://nixos.wiki/wiki/Qt the fix is to use `wrapQtAppsHook`, which is added by Qt5's `mkDerivation`. That's also what https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-515464616 says.

Unfortunately, this change *does not fix* `toggldesktop`. I'm submitting because it seems like the right thing to do anyway, and to ask if there are other things I could try. cc @yegortimoshenko @ttuegel

###### Things done

* Use latest version
* Use Qt5 `mkDerivation`

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81720
base-commit: eb5f3cac4f7823011e637d4b36fdcf0212305ecf
