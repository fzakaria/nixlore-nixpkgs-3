From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Wed, 17 Apr 2019 09:15:45 +0000
Message-ID: <58464.rc276149415@nixpkgs.nixlore.dev>
In-Reply-To: <58464.patch.1b3f6f5facc5@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.patch.1b3f6f5facc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r276149415
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -0,0 +1,153 @@
> [...]
> +        hostName = mkDefault ""; # use dhcp
> +        useNetworkd = true;
> +      };
> +
> +      /* Fetch the root password from the digital ocean metadata.
> +       * There is no specific route for this, so we use jq to get
> +       * it from the One Big JSON metadata blob */
> +      systemd.services.digitalocean-set-root-password = {

  should we add an assertion for `users.mutableUsers`  and disable this if it is set to `false`?
