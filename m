From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Fri, 17 May 2019 17:01:18 +0000
Message-ID: <60646.rc285209325@nixpkgs.nixlore.dev>
In-Reply-To: <60646.rc280955157@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev> <60646.rc280955157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#discussion_r285209325
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -640,14 +635,38 @@ in
> [...]
> +        ProtectSystem = "strict";
> +        ProtectHome = true;
> +        PrivateTmp = true;
> +        PrivateDevices = true;
> +        ProtectKernelTunables = true;
> +        ProtectKernelModules = true;
> +        ProtectControlGroups = true;
> +        StateDirectory = [ "${cfg.stateDirName} ${cfg.stateDirName}/logs" ];

We just pass that through to systemd, and systemd splits that with spaces.
