From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Tue, 18 Feb 2020 14:13:29 +0000
Message-ID: <79877.c587479338@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-587479338
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're on the topic of simplifying package expressions, we should ask whether packages should be functions at all. The main reason why they are functions is because you don't want to define all packages in one giant file. But things become much simpler if you *do* put everything in a giant file, see for example `perl-packages.nix` which doesn't use package functions (dependencies aren't passed around through function arguments but are obtained from the lexical environment). Since such a file becomes unwieldy, we could an [include mechanism](https://github.com/edolstra/nix/commit/571430e1b42010114780ec4c309da3193bdc345a), i.e.
```
firefox = include ./path/to/firefox.nix;
libfoo = include ./path/to/libfoo.nix;
libbar = include ./path/to/libbar.nix;
stdenv = ...;
```
where `firefox.nix` looks like
```
stdenv.mkDerivation {
  buildInputs = [ libfoo libbar ... ];
}
```
i.e. it doesn't take any arguments but just expects to be included in a lexical environment containing `stdenv`, `libfoo`, etc.

This style does break `.override` but arguably that's a good thing.

Another possibility is Bazel-style dependencies where packages themselves specify where to get their dependencies, so something like
```
buildInputs =
  [ (import ../path/to/libfoo.nix)
    (import ../path/to/libbar.nix)
    ...
  ];
```
but this changes semantics a lot.
