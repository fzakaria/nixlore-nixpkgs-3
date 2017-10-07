From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [NixOS] Fix + update `hardware.parallels` config option
Date: Sat, 07 Oct 2017 18:11:51 +0000
Message-ID: <27513.rc143336979@nixpkgs.nixlore.dev>
In-Reply-To: <27513.rc142077563@nixpkgs.nixlore.dev>
References: <27513@nixpkgs.nixlore.dev> <27513.rc142077563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27513#discussion_r143336979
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

@Mic92 Fixed! I removed prlcc as a global service, and everything still works.
