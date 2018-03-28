From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hans: init
Date: Wed, 28 Mar 2018 01:41:24 +0000
Message-ID: <36734.rc177619410@nixpkgs.nixlore.dev>
In-Reply-To: <36734.patch.30a56d72db90@nixpkgs.nixlore.dev>
References: <36734@nixpkgs.nixlore.dev> <36734.patch.30a56d72db90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36734#discussion_r177619410
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
> @@ -0,0 +1,161 @@
> [...]
> +        preStart = ''
> +          cat > /run/hans/script << EOF
> +            #!/bin/sh
> +            ${pkgs.hans}/bin/hans -f -u ${hansUser} ${cfg.server.extraConfig} -s ${cfg.server.ip} ${optionalString cfg.server.systemPings "-r"} ${optionalString (cfg.passwordFile != "") "-p $(cat \"${cfg.passwordFile}\")"}
> +          EOF
> +          chmod 700 /run/hans/script
> +        '';
> +        script = "/run/hans/script";

same here.
