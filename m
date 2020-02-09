From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sun, 09 Feb 2020 16:10:07 +0000
Message-ID: <77578.rc376795400@nixpkgs.nixlore.dev>
In-Reply-To: <77578.patch.636eb2315755@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.patch.636eb2315755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r376795400
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
> @@ -1,17 +1,51 @@
> [...]
> +
> +    dnsserver = { nodes, pkgs, ... }: {
> +      networking.firewall.allowedTCPPorts = [ 8055 53 ];
> +      networking.firewall.allowedUDPPorts = [ 53 ];
> +      systemd.services.pebble-challtestsrv = {
> +        enable = true;
> +        description = "Pebble ACME challenge test server";
> +        requires = [ ];

Any reason you have an empty requires here?
