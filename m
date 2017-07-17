From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add docFn to lib, to automatically generate documentation for lib functions
Date: Mon, 17 Jul 2017 18:02:50 +0000
Message-ID: <23505.rc127779549@nixpkgs.nixlore.dev>
In-Reply-To: <23505.rc105878534@nixpkgs.nixlore.dev>
References: <23505@nixpkgs.nixlore.dev> <23505.rc105878534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23505#discussion_r127779549
X-GitHub-Login: Profpatsch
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

I don’t know if that benchmark shows anything for nixpkgs itself. The complete evaluation of all (non-broken) package should be benchmarked, right?
