From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Fri, 09 Aug 2019 07:18:29 +0000
Message-ID: <66346.rc312355797@nixpkgs.nixlore.dev>
In-Reply-To: <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev> <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#discussion_r312355797
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/synaptics.nix b/nixos/modules/services/x11/hardware/synaptics.nix
> @@ -44,19 +44,19 @@ in {
>        };
>  
>        accelFactor = mkOption {
> -        type = types.nullOr types.string;
> +        type = types.nullOr types.str;

this is more of a joke, but...
```suggestion
        type = with types; nullOr (coercedTo float (toString) str);
```
