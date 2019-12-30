From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Mon, 30 Dec 2019 09:19:45 +0000
Message-ID: <76653.c569623282@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-569623282
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before writing the documentation fully, could you give a quick overview of the intended workflow? In particular, I think it would be worth recommending something to deal with Emacs integration (I've never managed to do this with Haskell, for example).

My workflow using this is to install say `agda.agdaWithPackages (p: [ p.standard-library ])`. This then has the effect of setting up the `libraries` file. Unfortunately at the moment there appears to be no nice way to write to defaults (it could be done by overriding the $AGDA_DIR environment variable. Therefore the user can either write their own or write an `.agda-lib` file for the directory they are working in.

I haven't tested it a lot yet, but with this workflow emacs integration seems to work out the box. If you wanted to get a version of agda from nix-shell, I think `direnv` and `direnv-mode` would be the easiest way to get this to work.

> I'm slightly concerned with the “compile everything and put it in /nix/store/” approach which (IIUC) this proposal sticks to. 

It does stick to this

> Compiling the standard library all in one go takes several gigabytes of RAM, which on some machines is a serious inconvenience. Other libraries can be worse (I imagine agda-categories is). 

This is why I have put `hydraPlatforms = []` on `agda-categories`. It takes a lot of RAM (see https://github.com/agda/agda-categories/issues/38)

> Also, it makes things much more difficult for those using master versions or working on a library. All caching is lost, even when only a tiny change to the library is made. Do you have recommendations for either of these situations?

I think it could be hard to work round this issue. Some things I thought of:
- For master versions of libraries, it might be easiest to just not use the nixified agda, I can't see much of a way round this. It would be easier to use a mix of nix packages and non nix packages if Agda let you specify multiple library files (as then one could be in the home directory and one in the nix store)
- I don't know much about the internals of Agda so this could be wrong, but perhaps it would take less RAM to individually compile each file instead of compiling an `Everything.agda` file (It seems to me that Agda tries to store the whole library in memory when using the `Everything.agda` file)
- Perhaps it could be set up to not build the library, and Agda could be told to put the `.agdai` files somewhere in the home directory (I tried `--compile-dir` though this didn't seem to do anything so I'm not sure how this works).
- This would be a lot more work but I definitely saw a haskell thing which generated a separate nix derivation for each file and compiled them separately somehow. Not sure this would be suitable for nixpkgs though
