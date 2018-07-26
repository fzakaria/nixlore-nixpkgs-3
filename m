From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: 67.0.3396.99 -> 68.0.3440.75
Date: Thu, 26 Jul 2018 16:49:22 +0000
Message-ID: <44132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44132
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New major stable release is [out](https://chromereleases.googleblog.com/2018/07/stable-channel-update-for-desktop.html) and contains [42 security fixes](https://bugs.chromium.org/p/chromium/issues/list?can=1&q=type%3Abug-security+label%3ARelease-0-M68&colspec=ID+Pri+M+Stars+ReleaseBlock+Component+Status+Owner+Summary+OS+Modified&x=m&y=releaseblock&cells=ids) as well as [ton](https://developers.google.com/web/updates/2018/07/nic68) of new features.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I've checked that stable branch builds, didn't check beta branch as it lags behind stable at this moment. Dev is broken due to work done to extract gn code out of Chromium (we could get another build speedup by building it separately, yay!), we'll need to figure it out separately.

---
CC @bendlas @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44132
base-commit: 886871538c15681575925a990a3f1b68ed9d5477
