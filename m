From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openrazer: init at 2.6.0
Date: Tue, 16 Jul 2019 21:31:43 +0000
Message-ID: <64552.rc304128277@nixpkgs.nixlore.dev>
In-Reply-To: <64552.patch.e9b167bef4a7@nixpkgs.nixlore.dev>
References: <64552@nixpkgs.nixlore.dev> <64552.patch.e9b167bef4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64552#discussion_r304128277
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
> @@ -0,0 +1,160 @@
> [...]
> +        default = pkgs.python3Packages.openrazer-daemon;
> +        defaultText = "pkgs.python3Packages.openrazer-daemon";
> +        description = ''
> +          Which package to use as the openrazer daemon.
> +        '';
> +      };
> +
> +      driverPackage = mkOption {

I personally don't like such '*Package' options because chances are, nobody will ever need them, and overlays can still be used to change the used packages if absolutely necessary. Until somebody needs them, I think more options are just noise. People have differing opinions on this though, see https://github.com/NixOS/nixpkgs/issues/50476. In any case, if these options seem needed, they can always be added later.
