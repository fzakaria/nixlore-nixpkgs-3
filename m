From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modules/hyperv-guest: improvements
Date: Wed, 01 Apr 2020 08:37:11 +0000
Message-ID: <83928.rc401446708@nixpkgs.nixlore.dev>
In-Reply-To: <83928.rc401431539@nixpkgs.nixlore.dev>
References: <83928@nixpkgs.nixlore.dev> <83928.rc401431539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83928#discussion_r401446708
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/hyperv-guest.nix b/nixos/modules/virtualisation/hyperv-guest.nix
> @@ -22,6 +22,18 @@ in {
>            Server 2008 R2 or earlier.
>          '';
>        };
> +
> +      enchanchedSessionMode = mkOption {

`mkEnableOption` defaults to false too: 

```
  mkEnableOption =
    # Name for the created option
    name: mkOption {
    default = false;
    example = true;
    description = "Whether to enable ${name}.";
    type = lib.types.bool;
  };
```
