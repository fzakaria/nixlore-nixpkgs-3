From: "lambda-11235" <lambda-11235@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redeclipse: init at 1.6.0
Date: Sun, 05 May 2019 17:20:37 +0000
Message-ID: <60952.rc281030956@nixpkgs.nixlore.dev>
In-Reply-To: <60952.rc280998428@nixpkgs.nixlore.dev>
References: <60952@nixpkgs.nixlore.dev> <60952.rc280998428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60952#discussion_r281030956
X-GitHub-Login: lambda-11235
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/redeclipse/default.nix b/pkgs/games/redeclipse/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  ];
> +
> +  sourceRoot = "base";
> +
> +  makeFlags = [ "-C src/" "prefix=$(out)" ];
> +
> +  patchPhase = ''
> +    # -ffast-math  triggers a bug in the gamma function.

I've included the patch.
