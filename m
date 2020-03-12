From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] StevenBlack-hosts: init at 2.5.52
Date: Thu, 12 Mar 2020 14:57:03 +0000
Message-ID: <80113.rc391679372@nixpkgs.nixlore.dev>
In-Reply-To: <80113.rc389211898@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev> <80113.rc389211898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113#discussion_r391679372
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/StevenBlack-hosts.nix b/nixos/modules/services/networking/StevenBlack-hosts.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +      services.stevenBlackHost.flags={
> +        compress = mkDefault true;
> +        skipstatichosts = mkDefault true;
> +      };
> +
> +      networking.extraHosts =
> +        builtins.readFile (pkgs.StevenBlack-hosts.override{

Just merged above PR, so this can be done now
