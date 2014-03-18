From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document why versionedDerivation should not be used
Date: Tue, 18 Mar 2014 12:54:41 +0000
Message-ID: <1957.c37928828@nixpkgs.nixlore.dev>
In-Reply-To: <1957@nixpkgs.nixlore.dev>
References: <1957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1957#issuecomment-37928828
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main objection to `versionedDerivation` is the wackiness of having package functions that take the version as an argument, i.e.

```
{ stdenv, fetchurl, version ? "5.3" }:
versionedDerivation "cups" version { ... }
```

There is nothing about the function interface that tells you what the valid values of `version` are, and thus what versions are supported. What you should do is return an attribute set containing the supported versions:

```
{ stdenv, fetchurl }:
{
  php_5_3 = ...;
  php_5_4 = ...;
}
```

Of course, you can factor out the commonality between versions any way you want, e.g.

```
let
  makePHP = common: stdenv.mkDerivation ({ ... } // common);
in {
  php_5_3 = makePHP {
    name = "php-5.3.50";
    src = fetchurl { ... };
  }
  ...
}
```

Alternatively, you can have separate files for each expression that include a file `common.nix` for the common stuff (like we do for the Linux kernel).
