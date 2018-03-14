From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Wed, 14 Mar 2018 22:01:10 +0000
Message-ID: <36927.rc174623555@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc174622627@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc174622627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r174623555
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,488 @@
> [...]
> +      { name, config, ... }: {
> +        options = {
> +
> +          paths = mkOption {
> +            type = with types; either path (nonEmptyListOf path);
> +            description = "Paths to back up.";
> +            example = "/home/user";
> +            apply = x: if isList x then x else [ x ];

It's just for convenience. I usually back up just one directory and this way I don't have to write the brackets. I can write `Path(s) to back up.` if you want :)
