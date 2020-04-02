From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tuptime: Init Package, Module and Test
Date: Thu, 02 Apr 2020 20:19:41 +0000
Message-ID: <83301.rc402586026@nixpkgs.nixlore.dev>
In-Reply-To: <83301.patch.b29d48acfb9d@nixpkgs.nixlore.dev>
References: <83301@nixpkgs.nixlore.dev> <83301.patch.b29d48acfb9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83301#discussion_r402586026
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/tuptime.nix b/nixos/modules/services/monitoring/tuptime.nix
> @@ -0,0 +1,84 @@
> [...]
> +  };
> +
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.systemPackages = [ pkgs.tuptime ];
> +
> +    users.users.tuptime.description = "tuptime database owner";

Do we really need to create a user for that? If the service only persists in its `StateDirectory`, it should be fine to just set `DynamicUser` to true.
