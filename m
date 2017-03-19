From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve lib/trivial and lib/lists docs
Date: Sun, 19 Mar 2017 20:20:25 +0000
Message-ID: <23929.rc106817400@nixpkgs.nixlore.dev>
In-Reply-To: <23929.rc106292741@nixpkgs.nixlore.dev>
References: <23929@nixpkgs.nixlore.dev> <23929.rc106292741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23929#discussion_r106817400
X-GitHub-Login: joachifm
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

But commutativity is what matters wrt whether foldr and foldl return the same result, no?
