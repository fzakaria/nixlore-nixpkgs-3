From: "curiousleo" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Tue, 12 Nov 2019 10:15:51 +0000
Message-ID: <72889.rc345119285@nixpkgs.nixlore.dev>
In-Reply-To: <72889.rc343186025@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.rc343186025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r345119285
X-GitHub-Login: curiousleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
> @@ -0,0 +1,57 @@
> [...]
> +          starts the lorri daemon as a service.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.user.sockets.${socketUnit} = {

I am not aware of a restriction on the systemd side that would force the socket and the service to have the same name. I used a variable here to "bind" everything that _must_ use the same identifier together.
