From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] xfce: delay package selection for pulseaudio volume to nixos modules
Date: Thu, 02 Mar 2017 06:28:41 +0000
Message-ID: <23382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23382
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In XFCE, for some reasons, the current setup that selects whether to use `xfce4volumed` and `xfce4volume-pulse` and whether or not to enable pulseaudio support in `xfce4mixer` doesn't work at all. No matter what I set for `hardware.pulseaudio.enable`, no pulseaudio support is enabled. Selecting them in `./pkgs` also makes it hard to install pulseaudio-enabled package hard when system-wise pulseaudio is not enabled (or on non-NixOS). Thus I suggest delaying the selection logic to the corresponding NixOS modules.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23382
base-commit: 1fbcce4448a99b2cf909670b49834cdb74dfb156
