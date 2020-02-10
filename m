From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Mon, 10 Feb 2020 01:09:48 +0000
Message-ID: <77578.rc376835689@nixpkgs.nixlore.dev>
In-Reply-To: <77578.rc376795769@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.rc376795769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r376835689
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
> @@ -79,15 +108,48 @@ in import ./make-test-python.nix {
> [...]
> +            domain = "*.example.com";
> +            dnsProvider = "exec";
> +            dnsPropagationCheck = false;
> +            credentialsFile = with pkgs; writeText "wildcard.env" ''
> +              EXEC_PATH=${dnsScript { inherit writeScript bash curl; dnsAddress = nodes.dnsserver.config.networking.primaryIPAddress; }}
> +            '';
> +            user = config.services.nginx.user;
> +            group = config.services.nginx.group;

I meant using nginx, but not the acme-specific support of it makes the test much more verbose. Maybe a nginx test with`serverAliases`, and a simple one which just looks at the certificate via `openssl x509 -in full.pem -text -noout | grep DNS`?
