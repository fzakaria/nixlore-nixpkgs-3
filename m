From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compilation with stack fails because argument list to hsc2hs is too long
Date: Sun, 18 Nov 2018 04:54:58 +0000
Message-ID: <49206.c439667822@nixpkgs.nixlore.dev>
In-Reply-To: <49206@nixpkgs.nixlore.dev>
References: <49206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49206#issuecomment-439667822
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Thanks for taking a look at this.

Unfortunately https://github.com/matthewbauer/nixpkgs/commit/83fef595b1c8ee1b1907ec214aae555a5d4fa60a doesn't seem to help.  I am still getting the same error as above.

Here is a commit for termonad where I change the nixpkgs pin:

https://github.com/cdepillabout/termonad/commit/c4f14cd0006ca91b547e28530735847c07699613

It is on this branch:

https://github.com/cdepillabout/termonad/tree/try-to-fix-hsc2hs-problem

If you are interested in testing this out yourself, you could clone Termonad, checkout the above branch, and run `stack build`.  It should fail when building the `haskell-gi` package.  (Although it builds about 100 other packages before it gets to `haskell-gi`.)

---------------------------------------------------------------------------------------------------

I thought this problem might be happening because of the environment variables that are set by nix (and stack?), so here is the output `stack exec -- env` with the new pinned nixpkgs from @matthewbauer in the previous commit:

https://gist.github.com/cdepillabout/74e7560440997973aa56ad3b7e26d8b1

There are a couple environment variables with relatively long values:

- `_PATH`
- `XDG_DATA_DIRS`
- `STACK_IN_NIX_EXTRA_ARGS`
- `PATH`
- `NIX_TARGET_LDFLAGS`
- `NIX_TARGET_CFLAGS_COMPILE`
- `NIX_LDFLAGS`
- `NIX_CFLAGS_COMPILE`
- `HOST_PATH`
