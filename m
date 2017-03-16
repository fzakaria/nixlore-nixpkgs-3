From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve lib/trivial and lib/lists docs
Date: Thu, 16 Mar 2017 13:41:16 +0000
Message-ID: <23929.rc106418673@nixpkgs.nixlore.dev>
In-Reply-To: <23929.rc106291685@nixpkgs.nixlore.dev>
References: <23929@nixpkgs.nixlore.dev> <23929.rc106291685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23929#discussion_r106418673
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -1,17 +1,44 @@
> [...]
>    id = x: x;
>  
> -  # Constant function.
> +  /* The constant function
> +     Ignores the second argument.
> +     Or: Construct a function that always returns a static value.
> +
> +     Type: const :: a -> b -> a

That’s implicit in that, like in `id` as well.

Since you only have an `a` (on which no operations are defined), you can only return it untouched (because there’s nothing you can do with it).
