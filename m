From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] essentia: init at 2.1_beta5
Date: Sat, 05 Oct 2019 07:16:18 +0000
Message-ID: <70389.rc331736561@nixpkgs.nixlore.dev>
In-Reply-To: <70389.rc331696607@nixpkgs.nixlore.dev>
References: <70389@nixpkgs.nixlore.dev> <70389.rc331696607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70389#discussion_r331736561
X-GitHub-Login: doronbehar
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

Same as in https://github.com/NixOS/nixpkgs/pull/70372#discussion_r331733772 .
