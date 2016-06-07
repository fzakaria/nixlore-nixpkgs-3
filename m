From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox-bin: 46.0.1 -> 47.0
Date: Tue, 07 Jun 2016 23:57:12 +0000
Message-ID: <16057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16057
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Various security fixes
- Enable VP9 video codec for users with fast machines
- Embedded YouTube videos now play with HTML5 video if Flash is not installed.
- View and search open tabs from your smartphone or another computer in a sidebar
- Allow no-cache on back/forward navigations for https resources
- Latgalu [ltg] locale added. Wikipedia tells us there are 164,500 daily speakers.
- FUEL (Firefox User Extension Library) has been removed. Add-ons relying on it will stop working.
- The browser.sessionstore.restore_on_demand preference has been reset to its default value (true) to avoid e10s performance problems. Because faster is better!
- The Firefox click-to-activate plugin whitelist has been removed.
- Other changes for web developers.

https://www.mozilla.org/en-US/firefox/47.0/releasenotes/
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16057
base-commit: 55ac62c660af9f1e042385ac9d6205e8b6f0e2ca
