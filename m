From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexyl: 0.3.0 -> 0.3.1
Date: Thu, 10 Jan 2019 22:10:33 +0000
Message-ID: <53770.rc246939608@nixpkgs.nixlore.dev>
In-Reply-To: <53770.patch.a083a56c151a@nixpkgs.nixlore.dev>
References: <53770@nixpkgs.nixlore.dev> <53770.patch.a083a56c151a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53770#discussion_r246939608
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hexyl/default.nix b/pkgs/tools/misc/hexyl/default.nix
> @@ -23,7 +23,7 @@ rustPlatform.buildRustPackage rec {
>      '';
>      homepage    = https://github.com/sharkdp/hexyl;
>      license     = with licenses; [ asl20 /* or */ mit ];
> -    maintainers = [];
> +    maintainers = with maintainers; [ dywedir ];
>      platforms   = platforms.linux ++ platforms.darwin;

In theory, hexyl 0.3.1 [supports Windows](https://github.com/sharkdp/hexyl/commit/8429b87594386aa020e8cdc421e07d9bc487fe87), though there's no prebuilt binary on the release. I'm not able to test this myself though.
