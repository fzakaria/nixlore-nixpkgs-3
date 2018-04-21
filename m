From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: init
Date: Sat, 21 Apr 2018 08:02:15 +0000
Message-ID: <38948.rc183203596@nixpkgs.nixlore.dev>
In-Reply-To: <38948.patch.59c498d91e39@nixpkgs.nixlore.dev>
References: <38948@nixpkgs.nixlore.dev> <38948.patch.59c498d91e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38948#discussion_r183203596
X-GitHub-Login: dotlambda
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

Since `extraArguments` is mapped to `-o` I think this should be mentioned in the description and the option renamed to `extraOptions`.
