From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Fri, 14 Feb 2020 10:08:29 +0000
Message-ID: <75800.rc379347128@nixpkgs.nixlore.dev>
In-Reply-To: <75800.patch.517b290754f6@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.patch.517b290754f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r379347128
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -4,16 +4,141 @@ with lib;
> [...]
> +      type = types.nullOr (types.listOf types.str);
> +      example = [ "wlp2s0" ];
> +      apply = x: if x == null then x else concatStringsSep " " x;
> +      default = null;
> +      description = ''
> +        List of interfaces to use.
> +      '';
> +    };

Can the interfaces change be done separately?
It's not needed for the network changes at all AFAICT so it's easily separated.
The reason is iwd and interface handling, especially naming, might need some careful work.

* Interface strings: interaction and reliance on use of `usePredictableInterfaceNames`
* Implications re:iwd's `UseDefaultInterface` (and the shipped `.link` file).
* (Is there some existing interface abstraction we should be tying to?)
* The service, I think?, if used with particular interfaces maybe should: `wants`, `requires` `sys-subsystem-net-devices-${ifacename-escaped-for-systemd}` (not sure)
* iwd's help doesn't tell you, but my reading of the code in `src/manager.c` suggests the interface list is comma-separated not space-separated, FWIW

All said, what's the use for specifying interfaces explicitly anyway? Just curious :).

And the rest is exciting and I think close to merge-ready, hence the suggestion for splitting off the interface-related bits.
Thoughts?
