From: "tindzk" <tindzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt: better organize system packages
Date: Thu, 17 Nov 2016 12:25:30 +0000
Message-ID: <20492.rc88441791@nixpkgs.nixlore.dev>
In-Reply-To: <20492.patch.caec57eafc14@nixpkgs.nixlore.dev>
References: <20492@nixpkgs.nixlore.dev> <20492.patch.caec57eafc14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20492#discussion_r88441791
X-GitHub-Login: tindzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/lxqt.nix b/nixos/modules/services/x11/desktop-managers/lxqt.nix
> @@ -18,8 +27,14 @@ in
> [...]
>      };
>  
> -  };
> +    environment.lxqt.excludePackages = mkOption {
> +      default = [];
> +      example = literalExample "[ pkgs.lxqt.qterminal ]";
> +      type = types.listOf types.package;
> +      description = "Which packages LXQt should exclude from the default environment";

Which packages LXQt should exclude -> Which LXQt packages to exclude
