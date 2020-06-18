From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add proper descriptions to some `settings` option types
Date: Thu, 18 Jun 2020 08:06:15 +0000
Message-ID: <88828.rc442043591@nixpkgs.nixlore.dev>
In-Reply-To: <88828.rc438538270@nixpkgs.nixlore.dev>
References: <88828@nixpkgs.nixlore.dev> <88828.rc438538270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88828#discussion_r442043591
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -583,6 +583,9 @@ rec {
>        functor = (defaultFunctor name) // { wrapped = [ t1 t2 ]; };
>      };
>  
> +    oneOrMore = t: either t (listOf t)

Well, you are right but in the context of a subset of Nix mapping to INI or TOML etc. it makes a difference. For example, if the top-level of an attrset is a `either t or (listOf t)`, this would be valid:
```nix
{ 
  database.address = "127.0.0.1";
  database.ports = [ 8001 ]; 
}
```
and would turn into something like
```TOML
[database]
address = "127.0.0.1"
ports = [ 8001 ]
```
On the other hand, `database.address = "127.0.0.1"` would not typecheck because it's not a list.

Maybe the name `oneOrMore` is not appropriate, because it appears to be a haskell-like `NonEmpty` but it's actually a different sum-type.
