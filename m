From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Wed, 02 Oct 2019 21:21:51 +0000
Message-ID: <66978.rc330777621@nixpkgs.nixlore.dev>
In-Reply-To: <66978.rc325399719@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.rc325399719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r330777621
X-GitHub-Login: infinisil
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

"should be safe" doesn't make me feel safe! Can we check that it's a link-local address?
