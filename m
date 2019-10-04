From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] essentia: init at 2.1_beta5
Date: Fri, 04 Oct 2019 21:43:47 +0000
Message-ID: <70389.rc331696607@nixpkgs.nixlore.dev>
In-Reply-To: <70389@nixpkgs.nixlore.dev>
References: <70389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70389#discussion_r331696607
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/essentia/default.nix b/pkgs/development/libraries/essentia/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +        numpy
> +      ]))
> +    ]
> +    ++ lib.optionals (gaiaSupport) [ gaia ]
> +  ;
> +  wafConfigureFlags = [
> +  ]
> +    ++ lib.optionals (pythonSupport) [ "--with-python" ]

Note that you can also use `lib.optional` for this and most of the others, which implies a singleton list, eg.:

```suggestion
    ++ lib.optional pythonSupport "--with-python"
```
