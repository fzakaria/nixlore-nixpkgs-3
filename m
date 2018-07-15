From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydron: init at 2018-07-11
Date: Sun, 15 Jul 2018 22:31:13 +0000
Message-ID: <43308.rc202556658@nixpkgs.nixlore.dev>
In-Reply-To: <43308.patch.38f2a3efbff4@nixpkgs.nixlore.dev>
References: <43308@nixpkgs.nixlore.dev> <43308.patch.38f2a3efbff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43308#discussion_r202556658
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hydron.nix b/nixos/modules/services/web-servers/hydron.nix
> @@ -0,0 +1,118 @@
> [...]
> +      '' + ''
> +        ${pkgs.hydron}/bin/hydron serve\
> +          ${optionalString (cfg.listenAddress != null) " -a ${cfg.listenAddress}"}
> +      '';
> +
> +      serviceConfig = {
> +        PermissionsStartOnly = true;
> +        Type = "simple";

`"simple"` is the default, can be removed
