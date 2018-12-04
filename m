From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Matomo archive processing service
Date: Tue, 04 Dec 2018 11:07:34 +0000
Message-ID: <47747.rc238617897@nixpkgs.nixlore.dev>
In-Reply-To: <47747.rc236881260@nixpkgs.nixlore.dev>
References: <47747@nixpkgs.nixlore.dev> <47747.rc236881260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47747#discussion_r238617897
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -169,8 +187,37 @@ in {
>        '';
>      };
>  
> +    # If this is run regularly via the timer,
> +    # 'Browser trigger archiving' can be disabled in Matomo UI > Settings > General Settings.
> +    systemd.services."matomo-archive-processing" = {

:+1:
