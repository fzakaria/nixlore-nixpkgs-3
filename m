From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Thu, 21 Feb 2019 17:19:43 +0000
Message-ID: <51733.rc259030887@nixpkgs.nixlore.dev>
In-Reply-To: <51733.patch.7f7209ef9ad1@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.patch.7f7209ef9ad1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r259030887
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -194,7 +205,16 @@ in
> [...]
> +      assertions = [
> +        { assertion = cfg.enableNvidia -> (config.hardware.opengl.driSupport32Bit or false);
> +          message = "Option enableNvidia requires 32bit support libraries";
> +        }];
>      }
> +    (mkIf cfg.enableNvidia {
> +      environment.etc."nvidia-container-runtime/config.toml".text =
> +        fileContents "${pkgs.nvidia-docker}/etc/config.toml";

I think that's just the same as
```nix
{
  environment.etc."nvidia-container-runtime/config.toml".source = "${pkgs.nvidia-docker}/etc/config.toml";
}
```
