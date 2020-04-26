From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wxPython_4_0 is not built for darwin
Date: Sun, 26 Apr 2020 07:02:08 +0000
Message-ID: <86040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86040
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
wxPython_4_0, [while accounting for darwin somewhat](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/wxPython/4.0.nix#L54), does not build there
likely because it uses wxGTK rather than [wxmac](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/wxwidgets/3.0/mac.nix)
this prevents kicad from being built on darwin

**To Reproduce**
Steps to reproduce the behavior:
0. on darwin, `nix-build '<nixpkgs>' -A wxPython_4_0`

**Expected behavior**
wxPython_4_0 to build on darwin and be usable by kicad there

**Additional context**
i maintain the kicad package and [already tried pinging the principle contributor](https://github.com/NixOS/nixpkgs/pull/82634#discussion_r403080903)

**Notify maintainers**
while there are no listed maintainers for this package
it was initially contributed by @tbenst (if you already investigated after the kicad PR ping, nothing relevant changed since)
and has a fair amount of contributions by @FRidh

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: wxPython_4_0
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86040
