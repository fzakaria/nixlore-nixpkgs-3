From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make docker-containers restart policy configurable
Date: Mon, 30 Dec 2019 17:55:41 +0000
Message-ID: <76479.rc362053879@nixpkgs.nixlore.dev>
In-Reply-To: <76479.rc361817499@nixpkgs.nixlore.dev>
References: <76479@nixpkgs.nixlore.dev> <76479.rc361817499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76479#discussion_r362053879
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -161,6 +161,15 @@ let
>              ["--network=host"]
>            '';
>          };
> +        restart = mkOption {
> +          type = types.enum [ "no" "on-success" "on-failure" "on-abnormal" "on-watchdog" "on-abort" "always" ];

I don't think it does currently but a user might patch their docker with [this](https://github.com/moby/moby/pull/13750) and I don't see much reason to leave it out either.
