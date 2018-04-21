From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: init
Date: Sat, 21 Apr 2018 08:25:51 +0000
Message-ID: <38948.rc183204102@nixpkgs.nixlore.dev>
In-Reply-To: <38948.rc183203596@nixpkgs.nixlore.dev>
References: <38948@nixpkgs.nixlore.dev> <38948.rc183203596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38948#discussion_r183204102
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -0,0 +1,133 @@
> [...]
> +    };
> +  };
> +
> +  config = {
> +    systemd.services =
> +      mapAttrs' (name: backup:
> +        let
> +          extraArguments = concatMapStringsSep " " (arg: "-o ${arg}") backup.extraArguments;

Can be each key only specified once?
