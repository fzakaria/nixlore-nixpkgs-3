From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Tue, 17 Sep 2019 21:44:15 +0000
Message-ID: <66978.rc325399426@nixpkgs.nixlore.dev>
In-Reply-To: <66978.patch.8bba28260af2@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.patch.8bba28260af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r325399426
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -0,0 +1,206 @@
> [...]
> +          Type = "oneshot";
> +        };
> +      };
> +
> +      /* Set the hostname from Digital Ocean, unless the user configured it in
> +       * the NixOS configuration */
> +      systemd.services.digitalocean-set-hostname = {
> +        enable = hostName == "";

How about `digitalocean-set-hostname = mkIf (hostName == "")` instead? This would then not clutter the users systemd services if they're not needed. Same for the others.
