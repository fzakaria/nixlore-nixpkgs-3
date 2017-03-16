From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve lib/trivial and lib/lists docs
Date: Thu, 16 Mar 2017 13:48:25 +0000
Message-ID: <23929.rc106420529@nixpkgs.nixlore.dev>
In-Reply-To: <23929.rc106292741@nixpkgs.nixlore.dev>
References: <23929@nixpkgs.nixlore.dev> <23929.rc106292741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23929#discussion_r106420529
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -35,13 +40,25 @@ rec {
>          else op (elemAt list n) (fold' (n + 1));
>      in fold' 0;
>  
> -  /* Left fold: `fold op nul [x_1 x_2 ... x_n] == op (... (op (op nul
> -     x_1) x_2) ... x_n)'.
> +  /* fold is an alias of foldr for historic reasons */
> +  # FIXME(Profpatsch): deprecate?
> +  fold = foldr;

Should probably be clarified in the docs, yes. It’s a non-trivial question that depends on the evaluation characteristics of the runtime.

If the operator is *not* associative, `foldl` and `foldr` will have different results.
Normally it is, though, so it becomes a question of how many thunks each function uses. There’s [an article on HaskellWiki](https://wiki.haskell.org/Foldr_Foldl_Foldl'), but I’m not sure if the same rules hold for our nixpkgs folds.
