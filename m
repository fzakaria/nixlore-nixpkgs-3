From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libngspice is not built for darwin
Date: Sun, 26 Apr 2020 06:23:42 +0000
Message-ID: <86039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86039
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
[libngspice is currently not built on darwin](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libngspice/default.nix#L24)
this prevents kicad from being built on darwin (official builds of kicad for MacOS are available)
libngspice [appears to support darwin](https://github.com/imr/ngspice/blob/master/build-for-mac-os.sh)

**To Reproduce**
Steps to reproduce the behavior:
0. on darwin, `nix-build '<nixpkgs>' -A libngspice`

**Expected behavior**
libngspice to build on darwin and be usable by kicad there

**Additional context**
i maintain the kicad package and [already tried pinging the libngspice maintainer](https://github.com/NixOS/nixpkgs/pull/82634#discussion_r403080903)

**Notify maintainers**
@bgamari if you already investigated after the kicad PR ping, nothing relevant changed since.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: libngspice
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86039
