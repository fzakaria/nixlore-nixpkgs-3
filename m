From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jetbrains.jdk: build from source
Date: Thu, 12 Mar 2020 00:03:59 +0000
Message-ID: <82361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82361
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Source is always better I guess, supports more architectures and we can patch things if needed.
Depends on #82349

Screenshot of WebStorm running with source-built jetbrains-jdk:

![screenshot](https://user-images.githubusercontent.com/3250809/76474739-d97d5700-63fc-11ea-8464-3977585b1e05.png)

Currently IntelliJ IDEs show this warning:
`Early Access Java versions may cause compatibility issues. Use a stable release version.`
This check is located here: https://github.com/JetBrains/intellij-community/blob/master/platform/platform-impl/src/com/intellij/ide/SystemHealthMonitor.java#L63

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82361
base-commit: b5f53a5b61599fd9e3389e9a2c9d18018d8c927c
