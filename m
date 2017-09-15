From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos: initrd/luks: allow to reuse passphrases, cleanup
Date: Fri, 15 Sep 2017 22:06:45 +0000
Message-ID: <29441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29441
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I hate typing long passphrases multiple times.

Works for me, but marking this as [WIP] because

* you should test it before merging, especially because nobody here has a Yubikey.
* there were some arguments against using `read -t 1 -rs` like "What happens if you type a char exactly when read fails on timeout? Would it echo a piece of password?" I tested it extensively and couldn't make it echo anything, but feel free to voice your opinion on that.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/cc @primeos @Calrama @Phreedom @abbradar from git blame

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29441
base-commit: b55c02e878b7b0677cd3f7ca3d041c07f8b58051
