From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium somehow tries to read `~/.nixpkgs/config.nix` during `nixos-rebuild build`
Date: Wed, 04 May 2016 19:15:35 +0000
Message-ID: <15225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15225
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Can't find why so far, but when building chromium on nixos, looks like `config_` is null in:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/default.nix#L57

So we fall back on `~/.nixpkgs/config.nix`.

cc // @aszlig @kmicu
### Steps to reproduce
```
$ mv ~/.nixpkgs/config.nix  ~/.nixpkgs/config.nix.bak
$ echo PARSE_ERROR\) >  ~/.nixpkgs/config.nix
$ nix-build --arg config '(import <nixos> {}).config.nixpkgs.config' '<nixpkgs>' -A chromium --show-trace
error: while evaluating the attribute ‘buildCommand’ of the derivation ‘chromium-49.0.2623.110’ at <nixpkgs>/pkgs/applications/networking/browsers/chromium/default.nix:67:3:
while evaluating the attribute ‘src’ of the derivation ‘chromium-49.0.2623.110’ at <nixpkgs>/pkgs/applications/networking/browsers/chromium/common.nix:99:5:
while evaluating the attribute ‘main’ at <nixpkgs>/pkgs/applications/networking/browsers/chromium/update.nix:38:5:
while evaluating anonymous function at <nixpkgs>/pkgs/top-level/default.nix:8:1, called from <nixpkgs>/pkgs/applications/networking/browsers/chromium/update.nix:4:12:
while evaluating ‘pkgsWithOverrides’ at <nixpkgs>/pkgs/top-level/default.nix:103:23, called from <nixpkgs>/pkgs/top-level/default.nix:98:10:
while evaluating ‘fix'’ at <nixpkgs>/lib/trivial.nix:35:10, called from <nixpkgs>/pkgs/top-level/default.nix:138:7:
while evaluating ‘extends’ at <nixpkgs>/lib/trivial.nix:54:24, called from <nixpkgs>/lib/trivial.nix:35:21:
while evaluating ‘extends’ at <nixpkgs>/lib/trivial.nix:54:24, called from <nixpkgs>/lib/trivial.nix:54:42:
while evaluating ‘stdenvOverrides’ at <nixpkgs>/pkgs/top-level/default.nix:131:31, called from <nixpkgs>/lib/trivial.nix:54:67:
while evaluating ‘optionalAttrs’ at <nixpkgs>/lib/attrsets.nix:316:25, called from <nixpkgs>/pkgs/top-level/default.nix:132:9:
while evaluating the attribute ‘stdenv’ at <nixpkgs>/pkgs/top-level/stdenv.nix:14:3:
syntax error, unexpected ')', expecting $end, at ~/.nixpkgs/config.nix:1:12
```
## Technical details
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 2ef7fbe4a0025a25005ada1b6435a6ec2659df16

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15225
