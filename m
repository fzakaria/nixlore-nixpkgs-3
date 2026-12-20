From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edgepad: init at 0.4.2; nixos/edgepad: init module
Date: Sun, 20 Dec 2026 22:19:21 +0000
Message-ID: <590512.rc4995299186@nixpkgs.nixlore.dev>
In-Reply-To: <590512.patch.b201cb4c6740@nixpkgs.nixlore.dev>
References: <590512@nixpkgs.nixlore.dev> <590512.patch.b201cb4c6740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590512#discussion_r4995299186
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/edgepad.nix b/nixos/modules/services/hardware/edgepad.nix
> @@ -0,0 +1,105 @@
> [...]
> +      wantedBy = [ "graphical-session.target" ];
> +      partOf = [ "graphical-session.target" ];
> +      unitConfig.ConditionPathExists = userConfig;
> +      restartTriggers = lib.mapAttrsToList (
> +        user: _: config.environment.etc.${configFile user}.source
> +      ) cfg.users;
> +
> +      serviceConfig = {

Should this be hardened? More info: https://github.com/NixOS/nixpkgs/issues/377827
