From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docker & docker-machine-xhyve: enable darwin support
Date: Mon, 20 Nov 2017 18:54:45 +0000
Message-ID: <31737.rc152079304@nixpkgs.nixlore.dev>
In-Reply-To: <31737.patch.1434c5ed9c5f@nixpkgs.nixlore.dev>
References: <31737@nixpkgs.nixlore.dev> <31737.patch.1434c5ed9c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31737#discussion_r152079304
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -174,17 +185,19 @@ rec {
> [...]
>      meta = {
>        homepage = https://www.docker.com/;
>        description = "An open source project to pack, ship and run any application as a lightweight container";
>        license = licenses.asl20;
> -      maintainers = with maintainers; [ nequissimus offline tailhook vdemeester ];
> -      platforms = platforms.linux;
> +      maintainers = with maintainers; [ nequissimus offline tailhook vdemeester periklis ];
> +      platforms = with platforms; [ linux darwin ];

this is causing the evaluation errors, things in `stdenv.lib.platforms` are already lists because some attributes contain multiple architectures.
