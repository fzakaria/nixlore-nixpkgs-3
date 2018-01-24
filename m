From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustc: adjust broken test src/test/run-pass/out-of-stack.rs
Date: Wed, 24 Jan 2018 11:15:48 +0000
Message-ID: <34222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34222
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That test broke after the glibc update at 0186286433cccbf6faf288c22df03e63e46dd94d .
It was adjusted, so that it expects the results, which actually happen.

This solves #34189.

This is an alternative to #34205. Please don't merge both.

###### Motivation for this change

`rustc` is currently broken on `nixos-17.09` since 0186286433cccbf6faf288c22df03e63e46dd94d.

###### Things done

Made the failing test think, that it expects what it gets.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34222
base-commit: 8b181d50556dffeccb0002138c1216e5bb9d7eb9
