From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yarn: add yarnpkg binary to outputs and use nodejs dependency
Date: Sat, 17 Feb 2018 00:45:02 +0000
Message-ID: <35063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35063
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
My company makes a few open source nodejs tools that call out to the nodejs package manage yarn, but some users of those tools also have hadoop installed on their systems, [which also provides a binary named `yarn`](https://github.com/yarnpkg/yarn/issues/673).  As that link indicates, this conflict was addressed by the node yarn developers by adding an additional identical binary called `yarnpkg`, and we use that solution by having our tools run yarn by calling `yarnpkg`.

For assorted reasons, I'd like us to start packaging yarn internally using nix, but in order to test and work on those externally shipped tools, we need the `yarnpkg` binary, and I don't see any reason why this package can't include it.

~While making that change, I noticed that the yarn commands were still looking for the "system" node, so I added an argument to the `makeWrapper` call to fix that.~ Never mind about that!  I was confused.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35063
base-commit: cc8c33e15979976b4f44acb7a7ee54dbde962a32
