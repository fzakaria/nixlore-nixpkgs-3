From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] asterisk: add lts version
Date: Thu, 02 Feb 2017 01:04:37 +0000
Message-ID: <22358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22358
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Asterisk has [a few different versions](http://www.asterisk.org/downloads/asterisk/all-asterisk-versions) available. Some of them might be more suitable for server use than others. I added a way to specify which asterisk version to use, and also a way to fetch external dependencies (it was doing it at build time, leading to hydra failures).

I'm not sure if what I'm doing is the correct way.

I also added myself as a maintainer to this package.

(cc: @grahamc, @DerTim1, @fpletz )
###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22358
base-commit: 072ebacb019fcfdda8afecc88e15c733ce382d5a
