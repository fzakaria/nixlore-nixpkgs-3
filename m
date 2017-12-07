From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ratox: 0.2.1 -> 0.4
Date: Thu, 07 Dec 2017 16:51:31 +0000
Message-ID: <32417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32417
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update.

The problem with both old and new ratox versions is that they have an outdated bootstrap node list and so can't connect to the DHT. If one is to patch the source with an updated node list it works. But I don't want to put a huge patch for that into nixpkgs. Just be aware that it wouldn't strictly "work" as-is if you run the compiled binary. This update is mainly a follow up to #22775 to drop `libtoxcore-old` derivation.

/cc @peterhoeg

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32417
base-commit: 8bcd948072f7cb07d14516813e74a5256e4b9408
