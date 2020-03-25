From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/quorum: init
Date: Wed, 25 Mar 2020 19:18:39 +0000
Message-ID: <83309.rc398108764@nixpkgs.nixlore.dev>
In-Reply-To: <83309.rc398082192@nixpkgs.nixlore.dev>
References: <83309@nixpkgs.nixlore.dev> <83309.rc398082192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83309#discussion_r398108764
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quorum.nix b/nixos/modules/services/networking/quorum.nix
> @@ -0,0 +1,202 @@
> [...]
> +    services.quorum = {
> +      enable = mkEnableOption "Bitcoin daemon";
> +
> +      dataDir = mkOption {
> +        type = types.path;
> +        default = "/var/lib/quorum";
> +        description = "The data directory for quorum.";
> +      };

I thought about the use case when someone wants to have that directory elsewhere (like ```/opt```) but I just realized, this is not possible with systemd.
