From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throttled: fix for Intel CPU throttling issues
Date: Mon, 27 May 2019 13:39:19 +0000
Message-ID: <62101.rc287794627@nixpkgs.nixlore.dev>
In-Reply-To: <62101.rc287617445@nixpkgs.nixlore.dev>
References: <62101@nixpkgs.nixlore.dev> <62101.rc287617445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62101#discussion_r287794627
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/throttled.nix b/nixos/modules/services/hardware/throttled.nix
> @@ -0,0 +1,19 @@
> [...]
> +      enable = mkEnableOption "fix for Intel CPU throttling";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.packages = [ pkgs.throttled ];
> +
> +    environment.etc."lenovo_fix.conf".source = "${pkgs.throttled}/etc/lenovo_fix.conf";

We have all sorts of obscure software in nixpkgs. I don't see why this is any different.

Re: `nixos-hardware`, I don't agree with your description of what it's for. The readme says "NixOS *profiles* covering hardware quirks." Now, we don't have a clear definition of what a "profile" is, but it seems that we usually use this to mean modules that just set other module options, and don't define any new functionality. That is, `nixos-hardware` is a convenient place to get a bunch of settings that work for your machine, but all the functionality comes from nixpkgs. You should be able to set it all up yourself without using `nixos-hardware`.

Maybe if/when we get flakes we'll want to revisit splitting up nixpkgs more, but I don't think doing it for random modules in the mean time is a good idea.
