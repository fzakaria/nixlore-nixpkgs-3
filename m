From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] criterion: init at version 2.3.3
Date: Mon, 07 Oct 2019 13:07:26 +0000
Message-ID: <70609.rc332006969@nixpkgs.nixlore.dev>
In-Reply-To: <70609.patch.d166cdd0a163@nixpkgs.nixlore.dev>
References: <70609@nixpkgs.nixlore.dev> <70609.patch.d166cdd0a163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70609#discussion_r332006969
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      pkg-config
> +      boxfort
> +      libcsptr
> +      dyncall
> +      nanomsg
> +    ];
> +
> +  # CMake needs a little help to find BoxFort and pkg-config

Is this a problem with `BoxFort`? If a fix for this can be applied in `BoxFort` instead of here that would be more desirable as every package/developer on nix using `BoxFort` conceivably has to implement this workaround.
