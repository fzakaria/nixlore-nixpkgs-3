From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sun, 09 Feb 2020 16:45:57 +0000
Message-ID: <77578.rc376797845@nixpkgs.nixlore.dev>
In-Reply-To: <77578.rc376795769@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.rc376795769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r376797845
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

I'm not sure - I'd expect `serverAliases` to work with that - if not, I'd consider it a bug.

I just find this test hard to understand. - If we can't use the nginx-provided ACME functionalities, probably it'd be more understandable to just not use nginx in the test, only configure the acme module, and check test certificate files appear.
