From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: respect meta.version in fetchurl output hash
Date: Sun, 18 Aug 2019 15:40:01 +0000
Message-ID: <43510.c522332120@nixpkgs.nixlore.dev>
In-Reply-To: <43510@nixpkgs.nixlore.dev>
References: <43510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43510#issuecomment-522332120
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upd on this small RFE. I've merged https://github.com/NixOS/nixpkgs/pull/66173, which made `meta.version` from fetchurl a thing. Even more, this wasn't explicitly proposed _here_, but I've implied that, now _source_ is an argument for an expression:

```
{ stdenv, fetchurl, python2Packages, makeWrapper, unzip, ...
,  mercurialSrc ? fetchurl rec {
    meta.name = "mercurial-${meta.version}";
    meta.version = "4.9.1";
    url = "https://mercurial-scm.org/release/${meta.name}.tar.gz";
    sha256 = "0iybbkd9add066729zg01kwz5hhc1s6lhp9rrnsmzq6ihyxj3p8v";
  }
}:
python2Packages.buildPythonApplication {

  inherit (mercurialSrc.meta) name version;
  src = mercurialSrc;
  ...
```
This change now allows overriding `src`, `name` and `version` through `.override {}`, without the need to call `.overrideAttrs`.
