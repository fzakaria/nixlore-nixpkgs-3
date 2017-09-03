From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker module: add overlay to kernelModule if overlay is storage driver
Date: Sun, 03 Sep 2017 14:52:52 +0000
Message-ID: <28924.rc136718579@nixpkgs.nixlore.dev>
In-Reply-To: <28924.patch.f09b92947232@nixpkgs.nixlore.dev>
References: <28924@nixpkgs.nixlore.dev> <28924.patch.f09b92947232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28924#discussion_r136718579
X-GitHub-Login: Mic92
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

Should this not be automatically loaded, if `mount -t overlay` is used?
