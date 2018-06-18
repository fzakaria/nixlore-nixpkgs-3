From: "ezyang" <ezyang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell deps that use backpack get mangled
Date: Mon, 18 Jun 2018 15:25:00 +0000
Message-ID: <40128.c398093198@nixpkgs.nixlore.dev>
In-Reply-To: <40128@nixpkgs.nixlore.dev>
References: <40128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40128#issuecomment-398093198
X-GitHub-Login: ezyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The registration code looks fine, because it is using ‘id’ to determine what name it should register as, and id does contain the instantiation ID (that’s the hash that is after the plus sign in the ID). Also, registration code being a problem is inconsistent with the symptoms, which is that the build products themselves are clobbering each other.
 
So, what I expect, is that Nix is feeding Cabal information about where it should “install” the files, and that’s the crux of the matter. In particular, these lines don’t look too good: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/generic-builder.nix#L141
 
Libsubdir is using `$pkgid` only, which looks bad to me. The default setting in Cabal is `$abi/$libname`; note the use of `$libname` here: `$libname` will record instantiation information; `$pkgid` does not. But I imagine that if we change this, there are knock on effects in the Nix file. `"--ghc-option=-optl=-Wl,-rpath=$out/lib/${ghc.name}/${pname}-${version}"` also looks questionable.
