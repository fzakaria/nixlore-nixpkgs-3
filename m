From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xfce service: add noDesktop option
Date: Wed, 27 Apr 2016 12:39:08 +0000
Message-ID: <15024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15024
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Several services in Xfce are particularly hard to disable when you want to use something else. Notably:

1) `xfce4-notifyd` is started unconditionally and needs to be killed if you want your own notification manager to work;
2) `xfdesktop` can be disabled via saving session settings, but sometimes is started in the middle of session and if killed then, restarted (presumably by the session daemon); you need to open `xfce4-session-settings`, kill it from there, save session and hope it won't repeat soon. Unfortunately, it's incompatible with XMonad (shows in foreground, with all apps and panel hidden underneath);
3) `xfce4-panel` can be disabled via saving session without it but _sometimes_ runs at startup anyway and it's annoying to kill it from time to time.

This option removes those three packages from environment if enabled. While this also has a benefit of saving space, I would be interested in less sledge-hammery fix for those problems from other Xfce+some WM users. FWIW I use XMonad + taffybar.

cc @vcunat (Xfce maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15024
base-commit: 2f6c2ecd47e3a01880d9535c918d5eb6a798822b
