From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing-relay module: init
Date: Sat, 17 Nov 2018 14:53:33 +0000
Message-ID: <50499.rc234410769@nixpkgs.nixlore.dev>
In-Reply-To: <50499.patch.08f24cadaa65@nixpkgs.nixlore.dev>
References: <50499@nixpkgs.nixlore.dev> <50499.patch.08f24cadaa65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50499#discussion_r234410769
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
> @@ -0,0 +1,122 @@
> [...]
> +      default = 22070;
> +      description = ''
> +        Port to listen on for serving the relay status API.
> +      '';
> +    };
> +
> +    openFirewall = mkOption {
> +      type = types.bool;

There is some controversy regarding such options actually https://github.com/NixOS/nixpkgs/pull/50256#pullrequestreview-173762690

Both sides have good points
