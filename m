From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kdeFramework: performance optimization
Date: Mon, 24 Oct 2016 15:07:11 +0000
Message-ID: <19827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19827
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Another micro optimization to improve evaluation speed / memory consumption.

These are two independent changes:

The first uses `qtbase.version` instead of parsing the version from the name. In my tests this worked, but I might have missed a qt version where this is not supported?  
CC @ttuegel 

The second change moves the compare out of the function since it does not depend on the function arguments. The effect is that the compare is only done once when the `kdeFramework` is evaluated and not every time `kdeFramework` is called.
Since this reduces readability a bit, I'm open for discussion.
### evaluation statistics:

| value | pre | post |
| --- | --- | --- |
| time elapsed: | 1.87 | 1.856 |
| environments allocated: | 538568 (18730072 bytes) | 538185 (18722288 bytes) |
| values allocated: | 1804472 (43307328 bytes) | 1802807 (43267368 bytes) |
| sets allocated: | 441918 (142269864 bytes) | 441708 (142258104 bytes) |
| number of thunks: | 1441150 | 1440319 |
| number of thunks avoided: | 1047037 | 1046623 |
| number of attr lookups: | 552736 | 551695 |
| number of primop calls: | 280003 | 279379 |
| total allocations: | 206764136 bytes | 206704632 bytes |
| total Boehm heap allocations: | 250171760 bytes | 250089840 bytes |
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19827
base-commit: df7b8df4ca800621c4305ee919184677b00e7ae8
