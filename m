From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make-system-tarball: allow alternate compression methods
Date: Sun, 18 Mar 2018 00:32:20 +0000
Message-ID: <37288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37288
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
sometimes an `xz` based tarball cant be used, and sometimes you may want to compress in parallel with `pixz` or `pigz`

###### Things done

added support for gzip, lzma, bzip2, parallel xz/gz
tested with `nix-build nixos/release.nix -A containerTarball.x86_64-linux`

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

the stats i gathered during testing:
```

xz:
real: 5m, user: 4m53s, size: 118mb

pixz:
real: 1m20, user: 5m26s, size: 129m

gzip:
real: 52sec, user: 39sec, size: 209mb

pigz:
real: 26sec, user: 41sec, size: 209mb

bzip2:
real: 1m39s, user: 1m18s, size: 180mb

lzma:
real: 5m3s, user: 4m56s, size: 118mb
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37288
base-commit: f37993367221eebebc80a3cf2d1a33107f6c4740
