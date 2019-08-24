From: "eugenezastrogin" <eugenezastrogin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] moc: disable curl support
Date: Sat, 24 Aug 2019 09:48:51 +0000
Message-ID: <67381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67381
X-GitHub-Login: eugenezastrogin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Recent moc package refactor enabled pretty much all compilation flags by default.
While moc itself works fine, it no longer exits gracefully. With both ffmpeg and curl support compiled in, player segfaults on exit. While this issue is being [investigated upstream](http://moc.daper.net/node/2553#comment-6256), I propose to disable curl support by default, since having it is less crucial then graceful closing of player for majority of users.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67381
base-commit: fce7cfc2a5581014eddad1a82315a3772c4d66bf
