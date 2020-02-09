From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sun, 09 Feb 2020 16:44:34 +0000
Message-ID: <77578.rc376797756@nixpkgs.nixlore.dev>
In-Reply-To: <77578.rc376795801@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.rc376795801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r376797756
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
> @@ -79,15 +108,48 @@ in import ./make-test-python.nix {
> [...]
> +            dnsPropagationCheck = false;
> +            credentialsFile = with pkgs; writeText "wildcard.env" ''
> +              EXEC_PATH=${dnsScript { inherit writeScript bash curl; dnsAddress = nodes.dnsserver.config.networking.primaryIPAddress; }}
> +            '';
> +            user = config.services.nginx.user;
> +            group = config.services.nginx.group;
> +          };
> +          systemd.targets."acme-finished-example.com" = {};

Please copy that comment over - I got drowned in the rest.
