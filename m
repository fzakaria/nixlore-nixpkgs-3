From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] StevenBlack-hosts: init at 2.5.52
Date: Mon, 13 Jul 2020 12:30:59 +0000
Message-ID: <80113.rc453614482@nixpkgs.nixlore.dev>
In-Reply-To: <80113.rc392682081@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev> <80113.rc392682081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113#discussion_r453614482
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/StevenBlack-hosts.nix b/nixos/modules/services/networking/StevenBlack-hosts.nix
> @@ -0,0 +1,45 @@
> [...]
> +        oneOf [bool str (listOf bool) (listOf str)]
> +      );
> +
> +    };
> +    whitelist = mkOption {
> +      description = "List of hosts to allow";
> +      default = "";
> +      type = types.lines;

I've clarified the description and add an example so that it's clear how to use the option
