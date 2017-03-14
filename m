From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add docFn to lib, to automatically generate documentation for lib functions
Date: Tue, 14 Mar 2017 11:04:29 +0000
Message-ID: <23505.rc105878534@nixpkgs.nixlore.dev>
In-Reply-To: <23505.patch.28df07737f55@nixpkgs.nixlore.dev>
References: <23505@nixpkgs.nixlore.dev> <23505.patch.28df07737f55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23505#discussion_r105878534
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fndoc.nix b/lib/fndoc.nix
> @@ -0,0 +1,15 @@
> [...]
> +    fn,
> +    examples ? [],
> +    example ? null
> +  }:
> +  let documentedFunction =
> +    {
> +      type = "documentedFunction";
> +      __functor = self: x: fn x;

Is that a magic accessor like `__toString`?
