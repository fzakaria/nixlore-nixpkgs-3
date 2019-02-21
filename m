From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Thu, 21 Feb 2019 17:19:56 +0000
Message-ID: <51733.rc259030982@nixpkgs.nixlore.dev>
In-Reply-To: <51733.patch.7f7209ef9ad1@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.patch.7f7209ef9ad1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r259030982
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -194,7 +205,16 @@ in
>  
>          startAt = optional cfg.autoPrune.enable cfg.autoPrune.dates;
>        };
> +
> +      assertions = [
> +        { assertion = cfg.enableNvidia -> (config.hardware.opengl.driSupport32Bit or false);

Unnecessary parens
