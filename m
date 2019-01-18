From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 18 Jan 2019 19:18:51 +0000
Message-ID: <53782.rc249157021@nixpkgs.nixlore.dev>
In-Reply-To: <53782.rc249139824@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.rc249139824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r249157021
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pprintpp/default.nix b/pkgs/development/python-modules/pprintpp/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  patches =
> +    let
> +      # https://github.com/wolever/pprintpp/pull/21
> +      nose-parameterized-patch = fetchpatch {
> +        url = "https://patch-diff.githubusercontent.com/raw/wolever/pprintpp/pull/21.patch";
> +        sha256 = "0k7lfbyqi3fi4zcjnv9rm4kc22ip9bq9jvc50h3dbq1r5w428y92";
> +      };
> +    in [ nose-parameterized-patch ];

That might change if you or upstream add commits or force-push.
