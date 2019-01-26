From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pulseaudio: disable flat-volumes by default
Date: Sat, 26 Jan 2019 17:59:28 +0000
Message-ID: <54622.rc251207153@nixpkgs.nixlore.dev>
In-Reply-To: <54622.patch.fdbe243e8cc7@nixpkgs.nixlore.dev>
References: <54622@nixpkgs.nixlore.dev> <54622.patch.fdbe243e8cc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54622#discussion_r251207153
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
> @@ -178,9 +178,9 @@ in {
>  
>          config = mkOption {
>            type = types.attrsOf types.unspecified;
> -          default = {};
> +          default = { flat-volumes = "no"; };

If we set the default here, if the user sets the config on their own to something, this value gets overridden, which is probably not what people would expect. I think it should be set like this in the config section of this module instead:

```nix
{
  config = {
    hardware.pulseaudio.config.flat-volumes = mkDefault "no";
  };
}
```

Then people can set other values without having `flat-volumes` turned on again.
