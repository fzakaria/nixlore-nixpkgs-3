From: "RaunoVV" <RaunoVV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pixiecore: initial commit
Date: Wed, 29 May 2019 11:04:05 +0000
Message-ID: <62113.rc288510376@nixpkgs.nixlore.dev>
In-Reply-To: <62113.rc288506589@nixpkgs.nixlore.dev>
References: <62113@nixpkgs.nixlore.dev> <62113.rc288506589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62113#discussion_r288510376
X-GitHub-Login: RaunoVV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,109 @@
> [...]
> +        type = types.int;
> +        default = 80;
> +        description = "Port to listen on for HTTP";
> +      };
> +
> +      statusPort = mkOption {
> +        type = types.int;
> +        default = 80;

Will Add   AmbientCapabilities = "cap_net_bind_service"; Should keep using 80 as it's pixiecore's own default port.
