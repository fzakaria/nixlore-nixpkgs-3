From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHC pax fixes
Date: Thu, 15 Dec 2016 12:53:54 +0000
Message-ID: <21163.rc92602937@nixpkgs.nixlore.dev>
In-Reply-To: <21163.rc92585515@nixpkgs.nixlore.dev>
References: <21163@nixpkgs.nixlore.dev> <21163.rc92585515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21163#discussion_r92602937
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.0.1.nix b/pkgs/development/compilers/ghc/8.0.1.nix
> @@ -57,6 +74,15 @@ stdenv.mkDerivation rec {
> [...]
>    postInstall = ''
> +    # ghci uses mmap with rwx protection at it implements dynamic
> +    # linking on its own. See:
> +    # - https://bugs.gentoo.org/show_bug.cgi?id=299709
> +    # - https://ghc.haskell.org/trac/ghc/ticket/4244
> +    # Therefore, we have to pax-mark the resulting binary.
> +    # Haddock also seems to run with ghci, so mark it as well.
> +    paxmark m $out/lib/${name}/bin/{ghc,haddock}

I believe the `ghci` reference is indeed intentional, it matches the discussions on the referenced gentoo bug and haskell ticket, reproduced below for convenience:

* https://bugs.gentoo.org/show_bug.cgi?id=299709
* https://ghc.haskell.org/trac/ghc/ticket/4244

See also: https://ghc.haskell.org/trac/ghc/ticket/12657

I'm not sure where the commentary belongs, but it does seem unfortunate to have multiple copies of it.  I'll poke at this some more, thanks for the review.
