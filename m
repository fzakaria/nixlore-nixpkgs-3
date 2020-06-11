From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add proper descriptions to some `settings` option types
Date: Thu, 11 Jun 2020 04:38:12 +0000
Message-ID: <88828.rc438538270@nixpkgs.nixlore.dev>
In-Reply-To: <88828.patch.fef8ffd55582@nixpkgs.nixlore.dev>
References: <88828@nixpkgs.nixlore.dev> <88828.patch.fef8ffd55582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88828#discussion_r438538270
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -583,6 +583,9 @@ rec {
>        functor = (defaultFunctor name) // { wrapped = [ t1 t2 ]; };
>      };
>  
> +    oneOrMore = t: either t (listOf t)

Data point: I expected oneOrMore to be 'listOf t' with minimum list length of 1, not two "separate" types.
