From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sun, 09 Feb 2020 16:25:37 +0000
Message-ID: <77578.rc376796494@nixpkgs.nixlore.dev>
In-Reply-To: <77578.rc376795769@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.rc376795769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r376796494
X-GitHub-Login: m1cr0man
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

I'm testing wildcard certs. You can't specify a wildcard cert through enableACME, and that option is tested elsewhere. Personally I use the cert for more than just nginx so I want to ensure it works hard way.
