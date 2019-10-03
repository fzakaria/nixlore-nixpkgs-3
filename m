From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Thu, 03 Oct 2019 06:15:01 +0000
Message-ID: <66978.rc330876654@nixpkgs.nixlore.dev>
In-Reply-To: <66978.rc325399719@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.rc325399719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r330876654
X-GitHub-Login: arianvp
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

It is by definition a link local address  because it's in the link-local private ip range. Ipv4 mandates that the IP-range isn't next-hopped https://tools.ietf.org/html/rfc3927. Only people on the same physical link can talk over  the link-local ip range
