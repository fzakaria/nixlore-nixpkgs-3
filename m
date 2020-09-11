From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realsense + examples + udev rules
Date: Fri, 11 Sep 2020 09:22:48 +0000
Message-ID: <87503.rc486901516@nixpkgs.nixlore.dev>
In-Reply-To: <87503.patch.8ae6d91e17a0@nixpkgs.nixlore.dev>
References: <87503@nixpkgs.nixlore.dev> <87503.patch.8ae6d91e17a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87503#discussion_r486901516
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/intel-realsense.nix b/nixos/modules/hardware/intel-realsense.nix
> @@ -0,0 +1,25 @@
> [...]
> +      default = false;
> +      description = '' Enable (intel) librealsense udev rules '';
> +    };
> +
> +    hardware.intel.realsense.package = mkOption {
> +      type = types.package;
> +      default = pkgs.librealsenseWithExamples;
> +      description = '' use pkgs.librealsense to avoid examples. The examples for instance contain realsense-viewer.'';

```suggestion
      description = ''
        The librealsense package to use.
      '';
      example = pkgs.librealsenseWithCuda;
```
