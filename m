From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types: loeOf -> listOf
Date: Tue, 15 Nov 2016 00:30:26 +0000
Message-ID: <20145.rc87925316@nixpkgs.nixlore.dev>
In-Reply-To: <20145.rc87717658@nixpkgs.nixlore.dev>
References: <20145@nixpkgs.nixlore.dev> <20145.rc87717658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20145#discussion_r87925316
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-environment.nix b/nixos/modules/config/system-environment.nix
> @@ -23,7 +23,7 @@ in
>          strings.  The latter is concatenated, interspersed with colon
>          characters.
>        '';
> -      type = types.attrsOf (types.loeOf types.str);
> +      type = with types; attrsOf (either str (listOf str));

That is puzzling, if the two variables are list of strings, they should be merged by the either merge function.

I tried with the following configuration.nix:

``` nix
{ config, pkgs, ... }:
{
  hardware.opengl.enable = true;
  hardware.sane.enable = true;
}
```

And it generate what seems to be a correct `pam-environment`:

```
LANG="en_US.UTF-8"
LD_LIBRARY_PATH="/nix/store/6vc7djgg34kp3lqlgb9nadk5kjq5yimh-sane-config/lib/sane:/run/opengl-driver/lib:/run/opengl-driver-32/lib"
LOCALE_ARCHIVE="/run/current-system/sw/lib/locale/locale-archive"
NIX_CONF_DIR="/etc/nix"
NIX_OTHER_STORES="/run/nix/remote-stores/*/nix"
NIX_PATH="nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels"
SANE_CONFIG_DIR="/nix/store/6vc7djgg34kp3lqlgb9nadk5kjq5yimh-sane-config/etc/sane.d"
TZDIR="/etc/zoneinfo"
```

Could you provide a configuration that trigger this problem?
