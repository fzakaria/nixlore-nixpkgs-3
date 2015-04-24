From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cabal derivations with `editedCabalFile` field are broken by new hackage metadata revisions
Date: Fri, 24 Apr 2015 10:52:07 +0000
Message-ID: <7532.c95891595@nixpkgs.nixlore.dev>
In-Reply-To: <7532@nixpkgs.nixlore.dev>
References: <7532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7532#issuecomment-95891595
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arhgg, I was looking at the wrong cabal builder on git hub repo... Good job for the fix.

Now however this old `haskellPackages`, surrounding tools and individual packages of
are become really irrelevant and a serious pitfall to people trying to understand what's
occurring with their haskellngPackages / haskellngPackages builds. This is even more
the case, now that  `nixpkgs/pkgs/build-support/cabal/default.nix` has been proven
broken and still contains broken code.

I think it has become the time to do one of 2 things:
1.  Completely remove all this old broken stuff.
2.  In all these broken files, add a big noticeable comment specifying
     that this is **deprecated** and possibly broken, specify what is the
     proper alternative file that does the job now (specifying the distinction between
     haskellng and haskellOld and add a reference to the procedure
     how to migrate from one to this other maybe adding some
     convincing points as to why migrate such as this issue). A link to
     such reference would do: 
     http://lists.science.uu.nl/pipermail/nix-dev/2015-January/015591.html, a
     wiki entry would be even better.
