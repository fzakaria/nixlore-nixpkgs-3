From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: expose StreamLocalBindUnlink sshd config option
Date: Mon, 15 Oct 2018 06:59:03 +0000
Message-ID: <48447.rc225054947@nixpkgs.nixlore.dev>
In-Reply-To: <48447.patch.79a1708deb46@nixpkgs.nixlore.dev>
References: <48447@nixpkgs.nixlore.dev> <48447.patch.79a1708deb46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48447#discussion_r225054947
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -110,6 +110,15 @@ in
>          '';
>        };
>  
> +      streamLocalBindUnlink = mkOption {
> +        type = types.enum ["yes" "no"];
> +        default = "no";

How about using `types.bool` instead
