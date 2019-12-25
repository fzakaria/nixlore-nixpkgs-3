From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-containers: Add enableOnBoot option
Date: Wed, 25 Dec 2019 18:35:21 +0000
Message-ID: <76480.rc361332030@nixpkgs.nixlore.dev>
In-Reply-To: <76480.patch.5399f9bb34ca@nixpkgs.nixlore.dev>
References: <76480@nixpkgs.nixlore.dev> <76480.patch.5399f9bb34ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76480#discussion_r361332030
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -161,11 +161,20 @@ let
>              ["--network=host"]
>            '';
>          };
> +
> +        enableOnBoot = mkOption {

maybe `autoStart` (similar to https://nixos.org/nixos/options.html#containers.%3Cname%3E.autostart)
