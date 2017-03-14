From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add docFn to lib, to automatically generate documentation for lib functions
Date: Tue, 14 Mar 2017 11:41:09 +0000
Message-ID: <23505.rc105884881@nixpkgs.nixlore.dev>
In-Reply-To: <23505.rc105878534@nixpkgs.nixlore.dev>
References: <23505@nixpkgs.nixlore.dev> <23505.rc105878534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23505#discussion_r105884881
X-GitHub-Login: ericsagnes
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

@zimbatm I was also curious about `__functor` performance so I made a quick little benchmark [here](https://gist.github.com/ericsagnes/d3770bc5e04328f943d9e60d4e64e0d4). (Not sure if it is the right way to benchmark nix function calls and if the results have any relevance)

Anyway, the results show that the use of functor increased the number of cycles by about 3% for that test.
