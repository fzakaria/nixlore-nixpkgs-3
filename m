From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Wed, 14 Mar 2018 21:56:59 +0000
Message-ID: <36927.rc174622627@nixpkgs.nixlore.dev>
In-Reply-To: <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r174622627
X-GitHub-Login: bjornfor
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

I would prefer to have type just be "nonEmptyListOf path". Reasoning: the option and its documentation is in plural, so not using a list feels weird to me.
