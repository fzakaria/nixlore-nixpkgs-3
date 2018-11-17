From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing-relay module: init
Date: Sat, 17 Nov 2018 14:15:31 +0000
Message-ID: <50499.rc234409795@nixpkgs.nixlore.dev>
In-Reply-To: <50499.patch.08f24cadaa65@nixpkgs.nixlore.dev>
References: <50499@nixpkgs.nixlore.dev> <50499.patch.08f24cadaa65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50499#discussion_r234409795
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
> @@ -0,0 +1,121 @@
> [...]
> +    systemd.services.syncthing-relay = {
> +      description = "Syncthing relay service";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        StateDirectory = builtins.baseNameOf dataDirectory;

`baseNameOf` is in the global scope, so `builtins.` isn't needed.
