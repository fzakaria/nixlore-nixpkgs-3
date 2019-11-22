From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for tuxedo-keyboard LED backlighting.
Date: Fri, 22 Nov 2019 09:43:45 +0000
Message-ID: <73885.rc349509082@nixpkgs.nixlore.dev>
In-Reply-To: <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
References: <73885@nixpkgs.nixlore.dev> <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73885#discussion_r349509082
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/tuxedo-keyboard.nix b/nixos/modules/hardware/tuxedo-keyboard.nix
> @@ -0,0 +1,30 @@
> [...]
> +let 
> +  # TODO: load tuxedo-keyboard from the kernel Packages
> +  cfg = config.tuxedo-keyboard;
> +  tuxedo-keyboard = config.boot.kernelPackages.tuxedo-keyboard;
> +in
> +  {
> +    options.tuxedo-keyboard = {
> +      enable = mkEnableOption "tuxedo-keyboard";

Changing the option like this would allow you to attach a description to it and document the options for the user:
```suggestion
      enable = mkOption {
        type = types.bool;
        default = false;
        description = ''
          Enables the tuxedo-keyboard driver.
          
          To configure the driver, pass the options to the `boot.kernelParams` configuration. TODO: finish description here
        '';
      };
```
