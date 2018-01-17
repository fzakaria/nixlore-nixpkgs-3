From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add packages for suricata
Date: Wed, 17 Jan 2018 10:21:22 +0000
Message-ID: <33886.rc162008044@nixpkgs.nixlore.dev>
In-Reply-To: <33886.rc161968915@nixpkgs.nixlore.dev>
References: <33886@nixpkgs.nixlore.dev> <33886.rc161968915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33886#discussion_r162008044
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyperscan/default.nix b/pkgs/development/libraries/hyperscan/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "-DBUILD_AVX512=ON"
> +    "-DBUILD_SHARED_LIBS=ON"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://01.org/hyperscan;
> +    description = "A high-performance multiple regex matching library";
> +    license = [ licenses.bsd3 licenses.bsd2 licenses.boost ];

You are right; interesting.

This prints `2`:

```
let
  a = { foo = 1; };
  b = { foo = 2; };
in

with a;
with b;

builtins.trace foo foo
```

And this prints `1`:

```
{ foo ? 1 }:

let
  b = { foo = 2; };
in

with b;

builtins.trace foo foo
```

I'm not sure if that's intended; that doesn't seem to follow proper scoping rules. If there is no ticket against NixOS/nix on this, perhaps one should be opened.
