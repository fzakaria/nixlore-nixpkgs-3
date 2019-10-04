From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] essentia: init at 2.1_beta5
Date: Fri, 04 Oct 2019 21:42:27 +0000
Message-ID: <70389.rc331696311@nixpkgs.nixlore.dev>
In-Reply-To: <70389@nixpkgs.nixlore.dev>
References: <70389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70389#discussion_r331696311
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/essentia/default.nix b/pkgs/development/libraries/essentia/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +      (python.withPackages(ps: with ps; [
> +        pyyaml
> +        numpy
> +      ]))
> +    ]
> +    ++ lib.optionals (gaiaSupport) [ gaia ]
> +  ;
> +  wafConfigureFlags = [

Superfluous empty list.
