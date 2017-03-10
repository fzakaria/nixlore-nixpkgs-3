From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] clementine: added switches for optional dependences
Date: Fri, 10 Mar 2017 22:28:47 +0000
Message-ID: <23730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23730
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added switches for ipod, mtp, cd and cloud support.
The switch for ipod support, specifically, allows users to build it without libplist, wich is marked as insecure.

###### Motivation for this change

issue #23696 

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
I have actually Tested using sandboxing and using `nix-shell -p clementine --run "clementine-review wip"`, but these methods seem to ignore `nixpkgs.config.clementine.ipod = false;` in my configuration.nix, so i get the same result i got before my changes, an error stating that libplist-1.12 is marked as insecure.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23730
base-commit: 8498f979a1297a1392bb90b22ec329c8112905db
