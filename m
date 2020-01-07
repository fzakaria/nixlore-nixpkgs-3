From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Introduce lazyAttrsOf
Date: Tue, 07 Jan 2020 15:42:05 +0000
Message-ID: <70138.rc363809976@nixpkgs.nixlore.dev>
In-Reply-To: <70138.patch.b48717d1eb9d@nixpkgs.nixlore.dev>
References: <70138@nixpkgs.nixlore.dev> <70138.patch.b48717d1eb9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70138#discussion_r363809976
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -274,7 +280,10 @@ rec {
>  
>      nonEmptyListOf = elemType:
>        let list = addCheck (types.listOf elemType) (l: l != []);
> -      in list // { description = "non-empty " + list.description; };
> +      in list // {
> +        description = "non-empty " + list.description;
> +        emptyValue = {};

```suggestion
       # Note: emptyValue is left as is, because another module may define an element.
```
