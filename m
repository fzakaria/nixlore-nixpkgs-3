From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] flashplayer: 11.2.202.644 -> 24.0.0.186 [Critical security fix]
Date: Wed, 21 Dec 2016 14:19:37 +0000
Message-ID: <21337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21337
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Critical security fix:
https://helpx.adobe.com/security/products/flash-player/apsb16-39.html

The version leaped from 11 to 24.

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

---

Tested x86_64 version:
- http://www.adobe.com/software/flash/about/ shows `24,0,0,186 installed`
- Plays sounds
- Plays movie

Issues:

- Should we keep the version 11?
- Is `mm.cfg` still effective?
- How to use `kcm_adobe_flash_player.so`?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21337
base-commit: 4a795afdbce7f20bdc1d902637439a04a66ffdad
