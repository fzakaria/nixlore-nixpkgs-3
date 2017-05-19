From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] common-updater-script: fix error handling
Date: Fri, 19 May 2017 13:39:29 +0000
Message-ID: <25919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25919
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`common-updater-script` uses `cmp` command to check errors, but it cannot find `cmp`, so results in the following log file:

```
/nix/store/ys5l41pwfja3lyjaw9mf9ia9ivi8y8kl-common-updater-scripts/bin/.update-source-version-wrapped: line 55: cmp: command not found
/nix/store/ys5l41pwfja3lyjaw9mf9ia9ivi8y8kl-common-updater-scripts/bin/.update-source-version-wrapped: line 69: cmp: command not found
/nix/store/ys5l41pwfja3lyjaw9mf9ia9ivi8y8kl-common-updater-scripts/bin/.update-source-version-wrapped: line 86: cmp: command not found
```

This PR adds `diffutils` as a dependency to fix it.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc: @dezgeg 

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25919
base-commit: c1609e4a4d59521953aefbed13e5888f85deb1fb
