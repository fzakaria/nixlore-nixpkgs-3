From: "curiousleo" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Tue, 12 Nov 2019 10:18:24 +0000
Message-ID: <72889.rc345120519@nixpkgs.nixlore.dev>
In-Reply-To: <72889.rc345112275@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.rc345112275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r345120519
X-GitHub-Login: curiousleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
> @@ -0,0 +1,56 @@
> [...]
> +    systemd.user.sockets.${socketUnit} = {
> +      description = "Socket for Lorri Daemon";
> +      wantedBy = [ "sockets.target" ];
> +      unitConfig = {
> +        ConditionUser = "!@system";
> +      };
> +      socketConfig = {
> +        ListenStream = "%t/${socketPath}";

See https://github.com/NixOS/nixpkgs/pull/72889#discussion_r345119285 - I think the variable makes the intention clearer.
