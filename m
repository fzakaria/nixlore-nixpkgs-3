From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Crystal package builder
Date: Mon, 26 Aug 2019 16:49:34 +0000
Message-ID: <67510.rc317692654@nixpkgs.nixlore.dev>
In-Reply-To: <67510.patch.a3aec20f266c@nixpkgs.nixlore.dev>
References: <67510@nixpkgs.nixlore.dev> <67510.patch.a3aec20f266c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67510#discussion_r317692654
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/build-package.nix b/pkgs/development/compilers/crystal/build-package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  configurePhase = args.configurePhase or ''
> +    runHook preConfigure
> +    ${lib.optionalString (shardsFile != null) "ln -s ${crystalLib} lib"}
> +    runHook postConfigure
> +  '';
> +
> +  buildInputs = args.buildInputs or [] ++ [ crystal ];

Is the `[] ++` needed here?
