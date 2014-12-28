From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Add support for GHCJS
Date: Sun, 28 Dec 2014 01:04:03 +0000
Message-ID: <5463.c68195133@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463#issuecomment-68195133
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > These patches break a lot of the auto-generation, which means it's going to be much harder to maintain the package set with this applied. :-(
> 
> With the last few commits, this should no longer be a problem. 

Oops, it appears I lied. Either `cabal2nix` will need some tweaking for`ghcjs-dom`, or I might just need to [set up an extension](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L9328)...

(Because `ghcjs-dom` requires different libs if you're building with `ghc` or `ghcjs`.)

**EDIT:** I think I have a commit almost ready that does the latter. Currently waiting on a rebuild.
