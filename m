From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xow: init at 0.4
Date: Mon, 30 Mar 2020 04:17:23 +0000
Message-ID: <83732.rc399918646@nixpkgs.nixlore.dev>
In-Reply-To: <83732.patch.081ed8f01261@nixpkgs.nixlore.dev>
References: <83732@nixpkgs.nixlore.dev> <83732.patch.081ed8f01261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83732#discussion_r399918646
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/uinput.nix b/nixos/modules/hardware/uinput.nix
> @@ -0,0 +1,19 @@
> +{ config, pkgs, lib, ... }:
> +
> +let
> +  cfg = config.hardware.uinput;
> +in {
> +  options.hardware.uinput = {
> +    enable = lib.mkEnableOption "Whether to enable uinput support";

`mkEnableOption` already prefixes the argument:

https://github.com/NixOS/nixpkgs/blob/2ce7e4ffb7893a0dd74c5f346cff3560db6dc930/lib/options.nix#L63-L68

```suggestion
    enable = lib.mkEnableOption "uinput support";
```
