From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throttled: fix for Intel CPU throttling issues
Date: Fri, 31 May 2019 09:30:45 +0000
Message-ID: <62101.rc289320011@nixpkgs.nixlore.dev>
In-Reply-To: <62101.rc289297748@nixpkgs.nixlore.dev>
References: <62101@nixpkgs.nixlore.dev> <62101.rc289297748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62101#discussion_r289320011
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/throttled.nix b/nixos/modules/services/hardware/throttled.nix
> @@ -0,0 +1,19 @@
> [...]
> +  options = {
> +    services.throttled = {
> +      enable = mkEnableOption "fix for Intel CPU throttling";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.packages = [ pkgs.throttled ];

It's got `WantedBy=multi-user.target`, so just installing the unit seems to be enough.
