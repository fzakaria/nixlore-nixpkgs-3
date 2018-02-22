From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos: properly disable sound by default, if stateVersion > 18.03
Date: Thu, 22 Feb 2018 21:46:37 +0000
Message-ID: <35366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35366
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#35355 done properly:

- no breaking of existing configs,
- no sneaking in any PulseAudio-related changes.

The change to `lib` is somewhat ugly because the original impl is and other places in `nixos` depend on those functions and their semantics. I made a minimal possible change that doesn't break anything existing. Lets refactor (and break custom `.merge` for custom types) later if anyone cares.

Closes #35319 and closes #35355.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35366
base-commit: 664cb083e756d3db1ea6b8433d3fa1d88046c6bd
