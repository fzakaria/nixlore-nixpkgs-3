From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve lib/trivial and lib/lists docs
Date: Wed, 15 Mar 2017 21:55:17 +0000
Message-ID: <23929.rc106292741@nixpkgs.nixlore.dev>
In-Reply-To: <23929.patch.cb9ff8bfa73f@nixpkgs.nixlore.dev>
References: <23929@nixpkgs.nixlore.dev> <23929.patch.cb9ff8bfa73f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23929#discussion_r106292741
X-GitHub-Login: zimbatm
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

If I don't know the difference and implications between foldl and foldr, which one should I use by default?
