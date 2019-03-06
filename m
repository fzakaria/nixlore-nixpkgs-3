From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: replacement of openssl with libressl with a overlay results in evaluation failures
Date: Wed, 06 Mar 2019 22:15:28 +0000
Message-ID: <56994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56994
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Something changed recently, breaking the libressl derivation.

### Steps to reproduce
I globally override openssl with libressl using 
```
packageOverrides = pkgs: rec {
  openssl = pkgs.libressl_2_8.override { fetchurl = pkgs.stdenv.fetchurlBoot; };
};
```
This usually works, but something must have changed, because I now see the error:
```
error: anonymous function at /nix/nixpkgs/pkgs/development/libraries/libressl/default.nix:1:1 called with unexpected argument 'buildPackages', at /nix/nixpkgs/lib/customisation.nix:124:63
(use '--show-trace' to show detailed location information)
```
Naively adding `buildPackages` to the libressl derivation's arguments set then yields:
```
error: anonymous function at /nix/nixpkgs/pkgs/development/libraries/libressl/default.nix:1:1 called with unexpected argument 'perl', at /nix/nixpkgs/lib/customisation.nix:124:63
(use '--show-trace' to show detailed location information)
building the system configuration...
```
And finally, adding `perl` makes everything build correctly.

I'm happy to submit a PR with this fix (or one just adding `...` instead of these named inputs), but it doesn't seem very neat to do that. Is there a better way?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56994
