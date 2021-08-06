From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 06 Aug 2021 07:31:16 +0000
Message-ID: <66415.rc684013602@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.10005589c301@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.10005589c301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r684013602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blitz/default.nix b/pkgs/development/libraries/blitz/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      "--disable-dot"
> +      "--disable-latex-docs"
> +      "--enable-simd-width=${toString simdWidth}"
> +    ]
> +    ++ optional enablePadding "--enable-array-length-padding"
> +    ++ optional enableSerialization "--enable-serialization"
> +    ++ optionals (boost != null) [ "--with-boost=${boost.dev}"
> +                                   "--with-boost-libdir=${boost.out}/lib" ]

```suggestion
    ++ optionals (boost != null) [
      "--with-boost=${boost.dev}"
      "--with-boost-libdir=${boost.out}/lib"
    ]
```
