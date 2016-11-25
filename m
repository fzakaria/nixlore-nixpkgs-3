From: "sopvop" <sopvop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple outputs for haskell ecosystem
Date: Fri, 25 Nov 2016 16:02:51 +0000
Message-ID: <4504.c262987001@nixpkgs.nixlore.dev>
In-Reply-To: <4504@nixpkgs.nixlore.dev>
References: <4504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4504#issuecomment-262987001
X-GitHub-Login: sopvop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Paths_pkgname module problem is real. A lot of haskell packages install data and use Paths_pkgname to access it. So even if you compile executable statically, you can still get 1.5GiB closure if you are not careful.
I propose to add following to generic-builder.nix:
Extra argument which defaults to false
```nix
{ args
, splitDataOutput ? false # backwards compatible
}
```
Conditional mutiple-outputs and configure flags
```nix
{
outputs = if splitDataOutput then [ "out" "data"] else ["out"];
defaultConfigureFlags = [
    "--verbose" "--prefix=$out" "--libdir=\\$prefix/lib/\\$compiler" "--libsubdir=\\$pkgid"
    (optionalString splitDataOutput "--datadir=$data/\\$datasubdir")
   other stuff ];
}
```
If it turns out that older cabal or ghc has problems with it, we can always back out.
At first this can be used to manually fix problematic packages, and later maybe cabal2nix
can automate that by examining PackageDescription.dataFiles.
