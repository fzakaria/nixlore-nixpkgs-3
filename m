From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/xserver: Changed xrandrHeads to support corresponding monitor section configuration in Xorg
Date: Mon, 24 Apr 2017 06:27:35 +0000
Message-ID: <15353.rc112872076@nixpkgs.nixlore.dev>
In-Reply-To: <15353.patch.79e712822fcf@nixpkgs.nixlore.dev>
References: <15353@nixpkgs.nixlore.dev> <15353.patch.79e712822fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15353#discussion_r112872076
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -33,12 +33,30 @@ let
> [...]
> +            else
> +              {
> +                output = nextHead;
> +                primary = if alreadyPrimary then false else index == 0;
> +                monitorConfig = "";
> +              }
> +            );
> +          primariness = if alreadyPrimary then true else processedHead.primary;

This could be simplified to:

```
primariness = alreadyPrimary || processedHead.primary;
```
