From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't override darwin.libiconv (or anything in stdenv) without breaking stdenv on Darwin
Date: Wed, 06 Jun 2018 13:56:19 +0000
Message-ID: <41584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41584
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
So every time I try to override libiconv, I get this error:
```
output '/nix/store/klskia16yxq5l8njyir7y3vz9a613rzy-stdenv-darwin' is not allowed to refer to the following paths:
     /nix/store/31ki2lpcjy12wj81alj2ax3i5hp6g15s-libiconv-osx-10.11.6
```
### Steps to reproduce

Here is a file that reproduces this issue:
```
(import <nixpkgs> {
  overlays = [ (self: super: {
    libiconv = super.libiconv.overrideAttrs (o: {
      name = "my-libiconv";
    });
  })];
}).stdenv
```
## Technical details

For some reason allowed requisites is not pulling in the overrided libiconv.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41584
