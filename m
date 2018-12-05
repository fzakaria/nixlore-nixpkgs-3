From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Matomo archive processing service
Date: Wed, 05 Dec 2018 20:43:03 +0000
Message-ID: <47747.rc239229851@nixpkgs.nixlore.dev>
In-Reply-To: <47747.patch.959ba6f05537@nixpkgs.nixlore.dev>
References: <47747@nixpkgs.nixlore.dev> <47747.patch.959ba6f05537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47747#discussion_r239229851
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -47,13 +51,27 @@ in {
> [...]
>            If you want to use another webserver than nginx, you need to set this to that server's user
>            and pass fastcgi requests to `index.php` and `piwik.php` to this socket.
>          '';
>        };
>  
> +      periodicArchiveProcessing = mkOption {
> +        type = types.bool;
> +        default = true;

Does it make sense for this to be true by default? Everybody using matomo will get it by default.
