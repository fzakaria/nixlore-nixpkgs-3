From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setting LD_LIBRARY_PATH breaks meld, ansible, possibly any Python app in Nixpkgs that use lib-dynload
Date: Mon, 10 Aug 2015 17:47:30 +0000
Message-ID: <9186.c129546582@nixpkgs.nixlore.dev>
In-Reply-To: <9186@nixpkgs.nixlore.dev>
References: <9186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9186#issuecomment-129546582
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All I meant is that it feels like this sort of thing would be captured "naturally" (probably a pain in practice) by having something like:

``` nix
{ stdenv, dep1, dep2 }:

let 
  pkg = stdenv.mkDerivation {
    buildInputs = [ dep1 dep2];
  };
in { runtimeDep1, runtimeDep2 }:
mkWrapperOverriding pkg [ runtimeDep1 runtimeDep2 ]
```

And then you can do most of the work "up front" using the compile-time dependency. At runtime, the wrapper would let you override the dependency (with `patchelf`, `LD_LIBRARY_PATH`, or something else) without rebuilding the whole thing.
