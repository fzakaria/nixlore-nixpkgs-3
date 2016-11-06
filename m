From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] either type: improve merge function
Date: Sun, 06 Nov 2016 23:57:31 +0000
Message-ID: <20228.rc86700358@nixpkgs.nixlore.dev>
In-Reply-To: <20228.patch.b007e5807b41@nixpkgs.nixlore.dev>
References: <20228@nixpkgs.nixlore.dev> <20228.patch.b007e5807b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20228#discussion_r86700358
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -333,7 +333,15 @@ rec {
>        name = "either";
>        description = "${t1.description} or ${t2.description}";
>        check = x: t1.check x || t2.check x;
> -      merge = mergeOneOption;
> +      merge = loc: defs:
> +        let
> +          defList = fold (d: acc: acc ++ [ d.value ]) [] defs;

This is simpler as `map (d: d.value)`, provided the ordering is irrelevant (which it looks to be below).
