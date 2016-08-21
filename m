From: "michaelmesser" <michaelmesser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: selenium-server-standalone install fails on OS X
Date: Sun, 21 Aug 2016 15:57:57 +0000
Message-ID: <17896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17896
X-GitHub-Login: michaelmesser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Selenium-server-standalone install fails on OS X
### Steps to reproduce

```
$ nix-env -i --show-trace selenium-server-standalone
installing ‘selenium-server-standalone-2.53.0’
error: while evaluating the attribute ‘installPhase’ of the derivation ‘selenium-server-standalone-2.53.0’ at /nix/store/qkzk4iy15jhms2w2ln9gqiff0bgafbmv-nixpkgs-16.09pre88706.b8e215f/nixpkgs/pkgs/development/tools/selenium/server/default.nix:12:3:
while evaluating ‘optionalString’ at /nix/store/qkzk4iy15jhms2w2ln9gqiff0bgafbmv-nixpkgs-16.09pre88706.b8e215f/nixpkgs/lib/strings.nix:138:26, called from /nix/store/qkzk4iy15jhms2w2ln9gqiff0bgafbmv-nixpkgs-16.09pre88706.b8e215f/nixpkgs/pkgs/development/tools/selenium/server/default.nix:29:21:
while evaluating ‘callPackageWith’ at /nix/store/qkzk4iy15jhms2w2ln9gqiff0bgafbmv-nixpkgs-16.09pre88706.b8e215f/nixpkgs/lib/customisation.nix:93:35, called from /nix/store/qkzk4iy15jhms2w2ln9gqiff0bgafbmv-nixpkgs-16.09pre88706.b8e215f/nixpkgs/pkgs/top-level/all-packages.nix:6247:18:
while evaluating ‘makeOverridable’ at /nix/store/qkzk4iy15jhms2w2ln9gqiff0bgafbmv-nixpkgs-16.09pre88706.b8e215f/nixpkgs/lib/customisation.nix:54:24, called from /nix/store/qkzk4iy15jhms2w2ln9gqiff0bgafbmv-nixpkgs-16.09pre88706.b8e215f/nixpkgs/lib/customisation.nix:97:8:
while evaluating anonymous function at /nix/store/qkzk4iy15jhms2w2ln9gqiff0bgafbmv-nixpkgs-16.09pre88706.b8e215f/nixpkgs/pkgs/development/tools/selenium/chromedriver/default.nix:1:1, called from /nix/store/qkzk4iy15jhms2w2ln9gqiff0bgafbmv-nixpkgs-16.09pre88706.b8e215f/nixpkgs/lib/customisation.nix:56:12:
assertion failed at /nix/store/qkzk4iy15jhms2w2ln9gqiff0bgafbmv-nixpkgs-16.09pre88706.b8e215f/nixpkgs/pkgs/development/tools/selenium/chromedriver/default.nix:7:1
```
## Technical details
- System: OS X 10.11.6
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre88706.b8e215f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17896
