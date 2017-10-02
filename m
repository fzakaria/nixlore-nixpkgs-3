From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [NixOS] Fix + update `hardware.parallels` config option
Date: Mon, 02 Oct 2017 18:35:41 +0000
Message-ID: <27513.rc142219835@nixpkgs.nixlore.dev>
In-Reply-To: <27513.rc142077563@nixpkgs.nixlore.dev>
References: <27513@nixpkgs.nixlore.dev> <27513.rc142077563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27513#discussion_r142219835
X-GitHub-Login: Mic92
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

Is there any recommendation by upstream? Running `x11` applications as root can create security problems because their is not user separation in x11.
