From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: Split boot libraries into individual outputs
Date: Thu, 05 Jul 2018 11:56:29 +0000
Message-ID: <43017.c402698416@nixpkgs.nixlore.dev>
In-Reply-To: <43017@nixpkgs.nixlore.dev>
References: <43017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43017#issuecomment-402698416
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Thanks for the comments! I think I am starting to understand what is going on, but I still have so many questions!

1.   > The idea with there is that instead of doing `buildCompiler` everywhere, we can just do `buildHaskellPackages.compiler`
     
     This sounds to me more or less like passing `pkgs` and `buildPackages` explicitly and then letting the expr get dependencies it wants manually instead of using `callPackage` 🤔. I can’t say that I find this idea bad, it’s quite the opposite, I think I like it, but it seems to contradict current nixpkgs practices. Don’t you think so?

2.  The generic builder builds both the package and its `Setup.hs`. In order to build the package it needs libs from `pkgs` and build tools from `pkgs.buildPackages`. In order to build `Setup.hs` it needs libs from `pkgs.buildPackages` and build tools from `pkgs.buildPackages.buildPackages`. I don’t think it currently has access to the latter, but, if I understand correctly, it works this around by using those six attributes of `mkDerivation`. So, it takes `nativeGhc` from `buildHaskellPackages`, which means it is shifted one back and then puts it into `pkgsBuildBuild` which, iiuc, shifts it two more back, which gives three, doesn’t it? And we wanted just two. Why even bother getting `nativeGhc` from `buildHaskellPackages` if it is the same `ghc` that we were given anyway?

        buildHaskellPackages = bh.packages.ghc822;
        ghc = bh.compiler.ghc822;

    What also makes me worry is that we use various `nativeGhc` attributes (assuming, I guess, that, in theory it can be a separate compiler than `ghc`, even though it can’t as the code above shows), but then we use these attributes from a “-1-compiler” with a “-3-compiler” when what we actually want is a “-2-compiler”. I have a feeling that I am missing something very important.

3. I completely don’t understand the different use of `buildHaskellPackages`. In GHC package sets it is just a build version of the same set. In GHCJS package sets it is a build version of, mmm, the set of packages used to build a matching(?) version of GHC? I don’t get it at all. :(
