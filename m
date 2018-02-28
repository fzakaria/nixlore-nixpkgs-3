From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to handle optional dependencies not available on the given (host) platform?
Date: Wed, 28 Feb 2018 18:00:23 +0000
Message-ID: <35906.c369326834@nixpkgs.nixlore.dev>
In-Reply-To: <35906@nixpkgs.nixlore.dev>
References: <35906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35906#issuecomment-369326834
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy I was trying to answer that, just skipped a lot I guess.

1. We can't just make `libunwind` `null` across the board, because some packages might require it.

2. We don't want to make checking at `strace` too verbose.

Let's have our cake and eat it too:

```nix
# in lib
{ 
  optionalDep = dep: if dep.meta.available or false then dep else null;
}
```

```nix
# strace v1, shorter
{ stdenv, libunwind }:

stdenv.mkDerivation {
  buildInputs = [ (stdenv.lib.optionalDep libunwind) ];
}
```

```nix
# strace v2, longer
{ stdenv
, supportUnwinding ? libunwind.meta.availible or false
, libunwind
}:

stdenv.mkDerivation {
  buildInputs = stdenv.lib.optional supportUnwinding libunwind;
  /* somethingElse = ... supportUnwinding ..; */
}
```
