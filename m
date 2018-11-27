From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: tweak the coding conventions
Date: Tue, 27 Nov 2018 18:16:05 +0000
Message-ID: <51113.rc236785502@nixpkgs.nixlore.dev>
In-Reply-To: <51113.rc236724794@nixpkgs.nixlore.dev>
References: <51113@nixpkgs.nixlore.dev> <51113.rc236724794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51113#discussion_r236785502
X-GitHub-Login: zimbatm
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

I think your version is fine.

I only really care about the mechanics of what happens when maintaining the code. So when the code evolves, if `elem{1,2,3}` are on distinct lines with no `[]` they are easily movable / commentable / sortable. A soft rule would be that if there are more than 2 elements in a list it's better to use the multi-line notation.

A variation of your example I have seen which is also quite nice is:
```
{
  list =
    [
      elem1
      elem2
      elem3
    ]
    ++ lib.optionals stdenv.isDarwin [ elem4 elem5 ]
    ++ lib.optionals stdenv.isLinux [ elem6 ]
    ;
}
```

Again here the same logic applies: each of the extra `++` is easily movable without having to worry of moving the `;` around.
