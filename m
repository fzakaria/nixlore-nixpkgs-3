From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] idea: set StartupWMClass on desktop item
Date: Wed, 25 May 2016 02:58:24 +0000
Message-ID: <15685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15685
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Idea products don't currently play well with the Gnome 3 launcher, as demonstrated by the screenshot, where the Intellij icon shows up twice instead of once.

![screenshot from 2016-05-24 22-52-02](https://cloud.githubusercontent.com/assets/399718/15526759/432cd518-2202-11e6-9d20-515399426da5.png)

The fix is to set `StartupWMClass` in the desktop entry file.

I looked up [the code that generates the wm class](https://github.com/JetBrains/intellij-community/blob/a430f80b82b617d7335481c42bb83db5b02af8b1/platform/platform-impl/src/com/intellij/ui/AppUIUtil.java), ran each product to verify the names with `xprop`, and installed `idea15-ultimate` into my profile to test that the result fixes the issue.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15685
base-commit: be5b596deb7f619fdc47dc2d39940bed8bf9a44d
