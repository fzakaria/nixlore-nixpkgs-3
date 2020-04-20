From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/virtualisation.podman: Init module
Date: Mon, 20 Apr 2020 09:19:46 +0000
Message-ID: <85604.rc411224564@nixpkgs.nixlore.dev>
In-Reply-To: <85604.patch.43f383c46472@nixpkgs.nixlore.dev>
References: <85604@nixpkgs.nixlore.dev> <85604.patch.43f383c46472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85604#discussion_r411224564
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman.nix b/nixos/modules/virtualisation/podman.nix
> @@ -0,0 +1,127 @@
> [...]
> +      '';
> +    };
> +
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    environment.systemPackages = [

Instead of sticking all these into the global env, why not generate `libpod.conf` instead which points to the right binaries?
