From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: respect meta.version in fetchurl output hash
Date: Sat, 14 Jul 2018 05:38:44 +0000
Message-ID: <43510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43510
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Sometimes Nix users do a mistake - when upgrading package they update only version/url and forget to change hash (`sha256`). The effect is that package is not updated.

While changed `url` shouldn't trigger any warnings by design, situation with version isn't that clear.

## Solution
Add `version` more love.

1. Make it common to specify source version via `meta.version`. Example of derivation with new style:
```
{ stdenv, fetchurl
}:

let
    src = fetchurl rec {
        meta.version = "1.2.0";
        url = "https://github.com/graknlabs/grakn/releases/download/v${meta.version}/grakn-dist-${meta.version}.tar.gz";
        sha256 = "0hjsfj0m80nhd6mdj2m3razamqhqavpvjx80v1nsgfrypp4lr88f";
    };
in
stdenv.mkDerivation {
    name = "grakn-${src.meta.version}";
    inherit src;
    inherit (src.meta) version;
    meta.version = src.meta.version;
}
```
I think most of fetchurl-s in Nixpkgs may get version attribute.
2. When `meta.version` is specified, change `outputHashMode` to "recursive" and use `meta.version` in hash computation.
3. Now, package *source* will be responsible for specifying package version. And changing *source* version will require changes to *source* hash. 
4. Out of added benefit, it will now be unneeded to change 1 symbol of hash to trigger redownload/rehash :smiley: 
5. Think of something similar for `fetchFromGithub` and co.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43510
