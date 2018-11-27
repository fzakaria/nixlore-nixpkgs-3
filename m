From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: tweak the coding conventions
Date: Tue, 27 Nov 2018 16:37:23 +0000
Message-ID: <51113.rc236747302@nixpkgs.nixlore.dev>
In-Reply-To: <51113.rc236724794@nixpkgs.nixlore.dev>
References: <51113@nixpkgs.nixlore.dev> <51113.rc236724794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51113#discussion_r236747302
X-GitHub-Login: jtojnar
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

```nix
{
  list = [
    elem1
    elem2
    elem3
  ] ++ lib.optionals stdenv.isDarwin [
    elem4
    elem5
  ];
}
```

looks good to me, though it is kind of similar to

```
someParameter = [ {
    foo = bar;
    baz = quux;
  } {
    some = more;
    stuff = here;
} ];
```
