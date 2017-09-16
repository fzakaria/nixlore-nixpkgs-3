From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker module: add overlay to kernelModule if overlay is storage driver
Date: Sat, 16 Sep 2017 04:07:32 +0000
Message-ID: <28924.rc139277659@nixpkgs.nixlore.dev>
In-Reply-To: <28924.rc136718579@nixpkgs.nixlore.dev>
References: <28924@nixpkgs.nixlore.dev> <28924.rc136718579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28924#discussion_r139277659
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -185,6 +184,11 @@ in
>  
>          startAt = optional cfg.autoPrune.enable cfg.autoPrune.dates;
>        };
> +
> +      boot.kernelModules =
> +        (optional (
> +          cfg.storageDriver == "overlay" || cfg.storageDriver == "overlay2"
> +        ) "overlay");

Hmm It did not work for me, I should check again.
