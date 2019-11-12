From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Tue, 12 Nov 2019 10:27:42 +0000
Message-ID: <72889.rc345124970@nixpkgs.nixlore.dev>
In-Reply-To: <72889.rc345111046@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.rc345111046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r345124970
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.user.sockets.${socketUnit} = {
> +      description = "Socket for Lorri Daemon";
> +      wantedBy = [ "sockets.target" ];
> +      unitConfig = {
> +        ConditionUser = "!@system";

I still think we shouldn't add that logic in the module then - if it's really an issue, this should be discussed upstream, and lorri might just refuse to start as root then.
