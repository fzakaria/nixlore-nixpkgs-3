From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for tuxedo-keyboard LED backlighting.
Date: Tue, 24 Dec 2019 23:46:04 +0000
Message-ID: <73885.rc361232817@nixpkgs.nixlore.dev>
In-Reply-To: <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
References: <73885@nixpkgs.nixlore.dev> <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73885#discussion_r361232817
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/tuxedo-keyboard.nix b/nixos/modules/hardware/tuxedo-keyboard.nix
> @@ -0,0 +1,37 @@
> [...]
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +
> +        description = ''
> +          Enables the tuxedo-keyboard driver.
> +          
> +          To configure the driver, pass the options to the `boot.kernelParams` configuration.

The docs aren't rendered with markdown, but docbook xml instead. So it's `<literal> boot.kernelParams</literal>` and `<link xlink:href="https://example.com"/>`. Render the docs with `nix-build nixos/release.nix -A manualHTML.x86_64-linux` and check the result to see whether it rendered decently.
