From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: do not recursively remove all directories in the path
Date: Sat, 11 Mar 2017 23:38:19 +0000
Message-ID: <23661.rc105544977@nixpkgs.nixlore.dev>
In-Reply-To: <23661.rc105543640@nixpkgs.nixlore.dev>
References: <23661@nixpkgs.nixlore.dev> <23661.rc105543640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23661#discussion_r105544977
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/dhparams.nix b/nixos/modules/security/dhparams.nix
> @@ -34,10 +40,19 @@ in
> [...]
> +        default = false;
> +        type = types.bool;
> +      };
>      };
>    };
>  
> -  config.systemd.services = {
> +  config.systemd.services = if !cfg.enable then {} else {

It's unclear whether optimization at that level is worth the loss of uniformity, but I'll leave that to your discretion.
