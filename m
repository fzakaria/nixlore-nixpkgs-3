From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mysql: split database provisioning into a separate systemd unit
Date: Mon, 10 Aug 2020 11:09:39 +0000
Message-ID: <81432.rc467832733@nixpkgs.nixlore.dev>
In-Reply-To: <81432.rc467545663@nixpkgs.nixlore.dev>
References: <81432@nixpkgs.nixlore.dev> <81432.rc467545663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81432#discussion_r467832733
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -438,72 +510,64 @@ in
> [...]
> +
> +      serviceConfig = mkMerge [
> +        commonServiceConfig
> +        {
> +          Type = "oneshot";
> +          RemainAfterExit = true;
> +        }
> +      ];

This would break users who have ran `mysql_secure_installation` because they would have no accounts they could authenticate against.
