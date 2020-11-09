From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Mon, 09 Nov 2020 06:01:36 +0000
Message-ID: <43795.c723778564@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-723778564
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed two issues with cross musl on nixpkgs (just applying patches from other people!)

My nixpkgs branch is here, https://github.com/expipiplus1/nixpkgs/tree/joe-haskell-cross. I've cross compiled a simple Haskell program (https://github.com/expipiplus1/quoth-the-enterprise, a little more complex than hello world) against pkgsMusl and pkgsStatic. `haskellPackages` required a few changes for correct static linking and cross compilation (https://github.com/expipiplus1/quoth-the-enterprise/blob/5cf1e84f0f6181ae4991eccd546b0f0c2de27ca9/static.nix#L12-L23). A PR which cross builds this package statically is here: https://github.com/expipiplus1/quoth-the-enterprise/pull/3

The fix for https://github.com/nh2/static-haskell-nix/issues/99 and https://github.com/NixOS/nixpkgs/issues/85924 was just applying @bgamari's patch to use a binary ghc which links against ncurses6 instead of 5 (https://github.com/expipiplus1/nixpkgs/commit/43788d3d7788e723354c676827e5b4c0f0be334b).

Although there was some talk about the efficacy of the binutils patch (https://sourceware.org/bugzilla/show_bug.cgi?id=16177#c9 and https://github.com/expipiplus1/nixpkgs/commit/14efdb229c6e08ba8d690de0d179f04b8d38e0b7) the resulting binary seems to run without issue on the target platform. ~There's still something not quite right about the patched binutils though, as ncurses fails to build its c++ demo and needs to be tweaked to not build it (https://github.com/expipiplus1/nixpkgs/commit/d732d4cee0c276f48b4de96ed69ccd6a660e9198).~ The ncurses patch isn't required.
