From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gaia: init at 2.4.5
Date: Fri, 04 Oct 2019 21:49:47 +0000
Message-ID: <70372.rc331698076@nixpkgs.nixlore.dev>
In-Reply-To: <70372.patch.d4c7ab3d85bc@nixpkgs.nixlore.dev>
References: <70372@nixpkgs.nixlore.dev> <70372.patch.d4c7ab3d85bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70372#discussion_r331698076
X-GitHub-Login: aszlig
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

As mentioned in https://github.com/NixOS/nixpkgs/pull/70389/files#r331696607, use of `lib.optional` here will already imply a singleton list.
