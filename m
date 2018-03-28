From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hans: init
Date: Wed, 28 Mar 2018 01:41:04 +0000
Message-ID: <36734.rc177619367@nixpkgs.nixlore.dev>
In-Reply-To: <36734.patch.33c34aff2fb4@nixpkgs.nixlore.dev>
References: <36734@nixpkgs.nixlore.dev> <36734.patch.33c34aff2fb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36734#discussion_r177619367
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iodine.nix b/nixos/modules/services/networking/iodine.nix
> @@ -108,10 +120,18 @@ in
> [...]
> +        preStart = ''
> +          cat > /run/iodine/${name}-script << EOF
> +            #!/bin/sh
> +            ${pkgs.iodine}/bin/iodine -f -u ${iodinedUser} ${cfg.extraConfig} ${optionalString (cfg.passwordFile != "") "-P $(cat \"${cfg.passwordFile}\")"} ${cfg.relay} ${cfg.server}
> +          EOF
> +          chmod 700 /run/iodine/${name}-script
> +        '';
> +        script = "/run/iodine/${name}-script";

same here.
