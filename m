From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 13 May 2020 08:21:43 +0000
Message-ID: <84122.rc424258790@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r424258790
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -312,11 +317,12 @@ rec {
> [...]
> -      else { right = t.right; wrong = [h] ++ t.wrong; }
> -    ) { right = []; wrong = []; });
> +    foldr
> +      (h: t:
> +        if pred h
> +        then { right = [ h ] ++ t.right; wrong = t.wrong; }
> +        else { right = t.right; wrong = [ h ] ++ t.wrong; }
> +      ) { right = [ ]; wrong = [ ]; });

I think because this is a partial function, the result should be:
```
partition = builtins.partition or (pred:
  foldr 
    (h: t:
      if pred h
      then { right = [ h ] ++ t.right; wrong = t.wrong; }
      else { right = t.right; wrong = [h] ++ t.wrong; }
    ) 
    { right = []; wrong = []; }
);
```
