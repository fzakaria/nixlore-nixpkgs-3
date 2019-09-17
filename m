From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Tue, 17 Sep 2019 23:34:29 +0000
Message-ID: <66978.rc325428556@nixpkgs.nixlore.dev>
In-Reply-To: <66978.rc325399719@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.rc325399719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r325428556
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -0,0 +1,206 @@
> [...]
> +       * This serves as a dependency for all the other metadata services. */
> +      systemd.services.digitalocean-metadata = {
> +        path = [ pkgs.curl ];
> +        description = "Get host metadata provided by Digitalocean";
> +        script = ''
> +          set -eu
> +          DO_DELAY_ATTEMPTS=0
> +          while ! curl -fsSLI http://169.254.169.254/metadata/v1.json > /dev/null; do

I'm more worried that unless you explicitly firewall it, any process can retrieve the same data. Though, the root password service in particular I think needs some changes and should probably also be disabled by default.

> Also it would be nice to download all files in this unit and store them somewhere to be accessed by the others (in a location only readable by root).

I'd considered that but decided against it just because I didn't feel like deciding on a proper path for it or dealing with the corner cases:

1. The hostname can be changed while the server is running, so you can restart that service to update it. Making it depend on data from the first makes that dependency relationship (and the meaning of the systemd service states) a bit more complicated?
2. Each service was interested in a different endpoint, so downloading them all when most services never even run seemed like an unnecessary extra second of boot time.

Though, I believe the json blob contains everything... so each service can probably just use jq to pick out the pieces they need from that one file. I believe the hostname one is the only mutable piece of data so it could just continue to use the network to simplify things.
