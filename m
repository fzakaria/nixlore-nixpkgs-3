From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: do not recursively remove all directories in the path
Date: Sat, 11 Mar 2017 22:44:46 +0000
Message-ID: <23661.rc105544227@nixpkgs.nixlore.dev>
In-Reply-To: <23661.rc105543640@nixpkgs.nixlore.dev>
References: <23661@nixpkgs.nixlore.dev> <23661.rc105543640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23661#discussion_r105544227
X-GitHub-Login: Ekleog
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

Hmm, I thought mkIf cfg.enable pushed the evaluation as far down as possible to avoid looping dependencies, and thus was slower?

Anyway, here is a version using optionalAttrs :)
