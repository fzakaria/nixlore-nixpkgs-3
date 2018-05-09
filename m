From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix android prebuilt ghc [Fixes #40194]
Date: Wed, 09 May 2018 17:36:50 +0000
Message-ID: <40210.rc187118378@nixpkgs.nixlore.dev>
In-Reply-To: <40210.rc187110751@nixpkgs.nixlore.dev>
References: <40210@nixpkgs.nixlore.dev> <40210.rc187110751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40210#discussion_r187118378
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.4.2-hsc2hs-cross-build.patch b/pkgs/development/compilers/ghc/8.4.2-hsc2hs-cross-build.patch
> @@ -0,0 +1,41 @@
> +Submodule utils/hsc2hs 9483ad1006..738f3666c8:

It's on `master` but not `8.4`. It's an update to a submodule, which complicates things. I tried doing `fetchPatch` on `https://git.haskell.org/ghc.git/commitdiff_plain/...`, but the change to the submodule is just shown as `-rev\n+rev`. Had to do `git diff --submodule=diff`, and I don't know of any end point that would have such a diff.
