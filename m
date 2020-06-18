From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add proper descriptions to some `settings` option types
Date: Thu, 18 Jun 2020 10:06:56 +0000
Message-ID: <88828.rc442116077@nixpkgs.nixlore.dev>
In-Reply-To: <88828.rc438538270@nixpkgs.nixlore.dev>
References: <88828@nixpkgs.nixlore.dev> <88828.rc438538270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88828#discussion_r442116077
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -583,6 +583,9 @@ rec {
>        functor = (defaultFunctor name) // { wrapped = [ t1 t2 ]; };
>      };
>  
> +    oneOrMore = t: either t (listOf t)

Yeah, I would not expect a type called `oneOrMore` to allow empty list as a value.

As is, the type is just a regular `listOf` which accepts omitting two characters (`[` and `]`) when passing a singleton. I do not see much value in that.
