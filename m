From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus: check alertmanager configuration
Date: Sun, 18 Nov 2018 13:04:06 +0000
Message-ID: <49756.rc234443753@nixpkgs.nixlore.dev>
In-Reply-To: <49756.patch.51c30821199f@nixpkgs.nixlore.dev>
References: <49756@nixpkgs.nixlore.dev> <49756.patch.51c30821199f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49756#discussion_r234443753
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
> @@ -119,26 +136,34 @@ in {
>      };
>    };
>  
> +  config = mkMerge [
> +    (mkIf cfg.enable {
> +      assertions = singleton {
> +        assertion = cfg.enable && (cfg.configuration != null || cfg.configText != null);

I think this assertion for `cfg.enable` can be dropped because it seems to be redundant after the `mkIf` above, but otherwise the changes look good to me :+1: 
```suggestion
        assertion = (cfg.configuration != null || cfg.configText != null);
```
