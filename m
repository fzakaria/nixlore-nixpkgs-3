From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Best way to install old versions of GHC?
Date: Tue, 08 Oct 2019 02:53:30 +0000
Message-ID: <70633.c539290604@nixpkgs.nixlore.dev>
In-Reply-To: <70633@nixpkgs.nixlore.dev>
References: <70633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70633#issuecomment-539290604
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zfnmxt 

> It seems like somehow I've overwritten the haskell attribute set or something. What am I doing wrong? Is there a better way?

I think this is the problem you're seeing.

There is a section in the nixpkgs manual about this:

https://nixos.org/nixpkgs/manual/#how-to-override-package-versions-in-a-compiler-specific-package-set

The part that starts with "This code is a little crazy" is an explanation of the problem you're seeing.

> I need to install GHC 8.0.2. I found this NUR repo that contains all GHC versions. (I was alternatively told to pin an old version of nixpkgs and get it from there--is there a good reason to chose option one over the other?)

It really depends.  If you need a whole Haskell package set, you need to get it from an old nixpkgs.  However, if all you want is the compiler, you can get it from `old-ghc-nix` or from old nixpkgs.

I don't know if there is really a good reason to pick one over the other.

`old-ghc-nix`:

- Solely maintained by @mpickering, who is a respected member of the Haskell community and GHC contributor.
- GHC is not built from source.
- There isn't really a cache (but it doesn't matter because the GHCs are not built from source).
- Not so many users?  (More likely for there to be bugs????)
- Only goes back to ghc-8.0.

old nixpkgs:

- Sometimes no longer maintained.  Old versions don't get updates for the most part.  For instance, https://howoldis.herokuapp.com/ suggests that the nixos-18.09 channel hasn't updated for the past 5 months or so.  However, it does look like there have been commits to the release-18.09 branch recently.  Old releases are disabled on Hydra after a while.  For example, Hydra doesn't even build nixos-17.09 anymore.
- GHC is built from source.
- There is sometimes a cache, but I don't know what would happen if you went back to really old versions of nixpkgs.  I just randomly checked ghc-7.6.3 from nixpkgs-17.09, and it does still appear to be in the cache.
- Lots of users (although old versions of nixpkgs probably don't have many users anymore).
- Goes back really far with lots of GHC versions.  For instance, I randomly checked nixpkgs-17.09, and it has back to ghc-7.0.4.
