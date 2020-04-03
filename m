From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tuptime: Init Package, Module and Test
Date: Fri, 03 Apr 2020 14:51:00 +0000
Message-ID: <83301.rc403061127@nixpkgs.nixlore.dev>
In-Reply-To: <83301.rc402586026@nixpkgs.nixlore.dev>
References: <83301@nixpkgs.nixlore.dev> <83301.rc402586026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83301#discussion_r403061127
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

Thanks for clarifying! LGTM then.
