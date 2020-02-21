From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Fri, 21 Feb 2020 19:25:20 +0000
Message-ID: <79925.rc382762900@nixpkgs.nixlore.dev>
In-Reply-To: <79925.rc382029457@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev> <79925.rc382029457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#discussion_r382762900
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nix-store-gcs-proxy.nix b/nixos/modules/services/networking/nix-store-gcs-proxy.nix
> @@ -0,0 +1,74 @@
> [...]
> +    type = types.attrsOf (types.submodule opts);
> +    default = {};
> +    description = ''
> +      Attribute set for a proxy for a particular GCS bucket.
> +    '';
> +  };
> +
> +  config.systemd.services = mapProxies (name: cfg: {

Very negligible for performance, I wouldn't worry about this.
