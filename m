From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hans: init
Date: Wed, 28 Mar 2018 01:39:57 +0000
Message-ID: <36734.rc177619247@nixpkgs.nixlore.dev>
In-Reply-To: <36734.patch.33c34aff2fb4@nixpkgs.nixlore.dev>
References: <36734@nixpkgs.nixlore.dev> <36734.patch.33c34aff2fb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36734#discussion_r177619247
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iodine.nix b/nixos/modules/services/networking/iodine.nix
> @@ -124,7 +144,15 @@ in
> [...]
> +        preStart = ''
> +          cat > /run/iodined/script << EOF
> +            #!/bin/sh
> +            ${pkgs.iodine}/bin/iodined -f -u ${iodinedUser} ${cfg.server.extraConfig} ${optionalString (cfg.passwordFile != "") "-P $(cat \"${cfg.passwordFile}\")"} ${cfg.server.ip} ${cfg.server.domain}
> +          EOF
> +          chmod 700 /run/iodined/script
> +        '';
> +        script = "/run/iodined/script";

You can put the same script here as a string, you wrote into `/run/iodined/script` without any need for shebangs.
