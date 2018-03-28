From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hans: init
Date: Wed, 28 Mar 2018 01:41:32 +0000
Message-ID: <36734.rc177619431@nixpkgs.nixlore.dev>
In-Reply-To: <36734.patch.30a56d72db90@nixpkgs.nixlore.dev>
References: <36734@nixpkgs.nixlore.dev> <36734.patch.30a56d72db90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36734#discussion_r177619431
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
> @@ -0,0 +1,161 @@
> [...]
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        preStart = ''
> +          cat > /run/hans/${name}-script << EOF
> +            #!/bin/sh
> +            ${pkgs.hans}/bin/hans -f -u ${hansUser} ${cfg.extraConfig} -c ${cfg.server} ${optionalString (cfg.passwordFile != "") "-p $(cat \"${cfg.passwordFile}\")"}
> +          EOF
> +          chmod 700 /run/hans/${name}-script

same here
