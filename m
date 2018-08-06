From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudstack-image: initial import
Date: Mon, 06 Aug 2018 23:43:40 +0000
Message-ID: <44573.rc208060495@nixpkgs.nixlore.dev>
In-Reply-To: <44573.patch.15f98b7192f7@nixpkgs.nixlore.dev>
References: <44573@nixpkgs.nixlore.dev> <44573.patch.15f98b7192f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44573#discussion_r208060495
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/cloudstack-config.nix b/nixos/modules/virtualisation/cloudstack-config.nix
> @@ -0,0 +1,43 @@
> [...]
> +    # Cloud-init configuration.
> +    services.cloud-init.enable = true;
> +    # Wget is needed for setting password. This is of little use as
> +    # root password login is disabled above.
> +    environment.systemPackages = [ pkgs.wget ];
> +    # CloudStack data source is not robust enough to start without the
> +    # network. Ensure dhcpcd.service has started.
> +    systemd.services.cloud-init.after = [ "local-fs.target" "network.target" "cloud-init-local.service" "dhcpcd.service" ];

As mentioned in #44524 we should fix this in the `cloud-init` module itself.
