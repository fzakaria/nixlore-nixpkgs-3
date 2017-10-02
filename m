From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [NixOS] Fix + update `hardware.parallels` config option
Date: Mon, 02 Oct 2017 15:19:04 +0000
Message-ID: <27513.rc142169291@nixpkgs.nixlore.dev>
In-Reply-To: <27513.rc142077563@nixpkgs.nixlore.dev>
References: <27513@nixpkgs.nixlore.dev> <27513.rc142077563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27513#discussion_r142169291
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
> @@ -89,5 +89,58 @@ in
>        };
>      };
>  
> +    systemd.services.prlcc = {
> +      description = "Parallels Control Center";
> +      wantedBy = [ "graphical.target" ];
> +      serviceConfig = {
> +        ExecStart = "${prl-tools}/bin/prlcc";

I put prlcc as a "global" to try and get dynamic resolution working on the login screen; it can be removed. The user service is the important one which works perfectly once logged in.

I don't recall seeing prldhd in prl-12, but there was prldnd. I'm not sure if they have the same functionality?
