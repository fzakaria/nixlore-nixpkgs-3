From: "andreivolt" <andreivolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lumo: init at 1.8
Date: Sun, 08 Apr 2018 18:33:25 +0000
Message-ID: <38619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38619
X-GitHub-Login: andreivolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgertm had a [previous attempt](https://github.com/NixOS/nixpkgs/pull/33691) at packaging lumo (a ClojureScript runtime) using the release binary and patchElf.

Unfortunately, that approach gives errors, so I went with a local build and it works perfectly, albeit with some hacks...

While the build requirements are pretty heavy (JDK + all project deps), this approach works and has no runtime deps.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38619
base-commit: 2b6bae5699450e1cf764e02fd70f75822d3d8079
