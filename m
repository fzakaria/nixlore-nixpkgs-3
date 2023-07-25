From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] light: support brightness control keys
Date: Tue, 25 Jul 2023 23:00:37 +0000
Message-ID: <60804.rc1274198564@nixpkgs.nixlore.dev>
In-Reply-To: <60804.patch.5e329241e8b5@nixpkgs.nixlore.dev>
References: <60804@nixpkgs.nixlore.dev> <60804.patch.5e329241e8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60804#discussion_r1274198564
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/light.nix b/nixos/modules/programs/light.nix
> @@ -17,11 +18,59 @@ in
> [...]
> +
>      };
>    };
>  
>    config = mkIf cfg.enable {
>      environment.systemPackages = [ pkgs.light ];
>      services.udev.packages = [ pkgs.light ];
> +    services.actkbd = mkIf config.programs.light.brightnessKeys.enable {

```suggestion
    services.actkbd = mkIf cfg.brightnessKeys.enable {
```
