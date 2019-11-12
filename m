From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Tue, 12 Nov 2019 11:05:53 +0000
Message-ID: <72889.rc345143588@nixpkgs.nixlore.dev>
In-Reply-To: <72889.rc345112805@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.rc345112805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r345143588
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
> @@ -0,0 +1,56 @@
> [...]
> +      description = "Socket for Lorri Daemon";
> +      wantedBy = [ "sockets.target" ];
> +      unitConfig = {
> +        ConditionUser = "!@system";
> +      };
> +      socketConfig = {
> +        ListenStream = "%t/${socketPath}";
> +        RuntimeDirectory = "lorri";

I assume we should set `RuntimeDirectory` in `lorri.service` too - it also requires `%t/lorri` - just in case people manually start `lorri.service`, without `lorri.socket` being enabled.
