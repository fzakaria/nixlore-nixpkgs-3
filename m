From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openjpeg: 2.1.0 -> 2.1.1 for critical bugfixes and no ABI break
Date: Sun, 25 Sep 2016 12:48:17 +0000
Message-ID: <18949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18949
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See:

https://github.com/uclouvain/openjpeg/blob/master/CHANGELOG.md
https://lwn.net/Vulnerabilities/700384/
https://lwn.net/Vulnerabilities/694625/
https://lwn.net/Vulnerabilities/659043/
https://github.com/NixOS/nixpkgs/issues/18856

Also openjpeg moved to github. Since the build is so heavily parameterized, I updated all the builds to use github.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18949
base-commit: 5000f5050a049327999fbeea82f17266386ff125
