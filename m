From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Add ocaml-cow & update needed ocaml-packages (especially async_ssl related stuff)
Date: Sat, 18 Feb 2017 22:01:37 +0000
Message-ID: <22967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22967
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

### State of this PR

I expect to break a few packages with this PR, but I wanted to open this for discussion as soon as possible.

Known breakages are currently:

* `  ocamlPackages_4_02.trv`  

I am eager to hear your opinions! Especially if you know a good method for testing for breakages inside `  ocamlPackages`  .

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22967
base-commit: 785fbfac65b66ff4cef32525c7a6cb2b1c9e58c0
