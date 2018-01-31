From: "ktf" <ktf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Override version in overlay
Date: Wed, 31 Jan 2018 12:51:05 +0000
Message-ID: <34452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34452
X-GitHub-Login: ktf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Maybe I've a too naive understanding of nix, however when I try to override the version of a given package using the following overlay:
```nix
self: super:
{
  myZlib = super.zlib.override { version = "v1.2.8"; };
}
```
I get:
```
error: anonymous function at /nix/store/kj7mjqng86c59kaqyx5rzf75i9gdizfk-nixpkgs-17.09pre116788.0adc0668b37/nixpkgs/pkgs/development/libraries/zlib/default.nix:1:1 called with unexpected argument ‘version’, at /nix/store/kj7mjqng86c59kaqyx5rzf75i9gdizfk-nixpkgs-17.09pre116788.0adc0668b37/nixpkgs/lib/customisation.nix:74:12
```
### Steps to reproduce

In `nix-repl`:
```
:l <nixpkgs>
zlib.override { version = "v1.2.8"; }
```
## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.4.0, macOS 10.13.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixpkgs-17.09pre116788.0adc0668b37"`
 - channels(ktf): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34452
