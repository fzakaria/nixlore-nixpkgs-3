From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [NixOS] Fix + update `hardware.parallels` config option
Date: Mon, 02 Oct 2017 08:23:48 +0000
Message-ID: <27513.rc142077563@nixpkgs.nixlore.dev>
In-Reply-To: <27513.patch.2ce30c5b5303@nixpkgs.nixlore.dev>
References: <27513@nixpkgs.nixlore.dev> <27513.patch.2ce30c5b5303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27513#discussion_r142077563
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

I am not familiar at all with parallels to excuse my question:
What does `prlcc` that it is started both as a global service and a user in a graphical session?
