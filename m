From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gaia: init at 2.4.5
Date: Sat, 05 Oct 2019 05:35:51 +0000
Message-ID: <70372.rc331733772@nixpkgs.nixlore.dev>
In-Reply-To: <70372.rc331698076@nixpkgs.nixlore.dev>
References: <70372@nixpkgs.nixlore.dev> <70372.rc331698076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70372#discussion_r331733772
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gaia/default.nix b/pkgs/development/libraries/gaia/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  ]
> +    ++ lib.optionals (pythonSupport) [
> +      pythonEnv
> +    ]
> +  ;
> +  wafConfigureFlags = [
> +  ]
> +    ++ lib.optionals (pythonSupport) [ "--with-python-bindings" ]

I've had comments in the past saying that `lib.optionals` should always be preferred over `lib.optional`. See https://github.com/NixOS/nixpkgs/pull/65480#discussion_r315800912 . I wouldn't mind that much but I tend to agree a little bit with `@timokau`.
