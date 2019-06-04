From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throttled: fix for Intel CPU throttling issues
Date: Tue, 04 Jun 2019 08:38:23 +0000
Message-ID: <62101.rc290185848@nixpkgs.nixlore.dev>
In-Reply-To: <62101.rc289297748@nixpkgs.nixlore.dev>
References: <62101@nixpkgs.nixlore.dev> <62101.rc289297748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62101#discussion_r290185848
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

I read the nixos manual. You're right - I fixed it.
