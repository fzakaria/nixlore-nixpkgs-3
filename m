From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config.hardware.onlykey configuration option
Date: Sun, 18 Mar 2018 05:26:10 +0000
Message-ID: <33794.rc175277706@nixpkgs.nixlore.dev>
In-Reply-To: <33794.patch.738bcfdef8bb@nixpkgs.nixlore.dev>
References: <33794@nixpkgs.nixlore.dev> <33794.patch.738bcfdef8bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33794#discussion_r175277706
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/onlykey.nix b/nixos/modules/hardware/onlykey.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ## it is important to add udev rule for OnlyKey for it to work on Linux
> +
> +  ####### implementation
> +
> +  config = mkIf config.hardware.onlykey.enable {
> +    services.udev.extraRules =
> +      ''
> +      # UDEV Rules for Teensy boards, http://www.pjrc.com/teensy/

This whole block appears to be copied from a file. Either:

1. download the file to the containing directory. Use builtins.readFile.
2. remove the superfluous comments about how to install the file. Not relevant.
