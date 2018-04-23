From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ecl: Use boehmgc
Date: Mon, 23 Apr 2018 22:28:10 +0000
Message-ID: <39391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39391
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`ecl` has its own gc and can use either that or `boehmgc`. sage needs `boehmgc`. I'm not entirely sure if its better in all cases, the best I could find on the topic is https://common-lisp.net/project/ecl/static/manual/pr01s06.html which mentions that it is needed on OpenBSD (so apperently more portable).

I'd guess that a dedicated gc is probably better than one maintained by the `ecl` developers.

I should've included that in my last ecl PR, but I just now realized that I need it.

@7c6f434c (why doesn't github allow the PR creator to request a review? :/)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39391
base-commit: 16408d3920735fb2069c33cac8750ac9e021f96a
