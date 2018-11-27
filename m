From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: tweak the coding conventions
Date: Tue, 27 Nov 2018 15:50:16 +0000
Message-ID: <51113.rc236724794@nixpkgs.nixlore.dev>
In-Reply-To: <51113.patch.80cff57b50f1@nixpkgs.nixlore.dev>
References: <51113@nixpkgs.nixlore.dev> <51113.patch.80cff57b50f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51113#discussion_r236724794
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
> @@ -56,25 +56,30 @@ foo { arg = ...; }
> [...]
> -    elem2
> -    elem3
> -  ];
> +list = [
> +  elem1
> +  elem2
> +  elem3
> +];

What would you suggest for this common case?

```nix
{
  list =
    [
      elem1
      elem2
      elem4
    ] ++ lib.optionals stdenv.isDarwin [ elem4 elem5 ];
}
```

I like the extra indentation, since it needs top-level keys easy to spot, but if the `[` is on the same line as the `=`, that doesn't really make sense.
