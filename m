From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixiecore: init
Date: Thu, 26 Mar 2020 10:05:14 +0000
Message-ID: <83406.rc398450844@nixpkgs.nixlore.dev>
In-Reply-To: <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
References: <83406@nixpkgs.nixlore.dev> <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83406#discussion_r398450844
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,120 @@
> [...]
> +      kernel = mkOption {
> +        type = types.str;
> +        default = "";
> +        description = "Kernel path. Ignored unless mode is set to 'boot'";
> +      };
> +
> +      initrd = mkOption {
> +        type = types.str;

This should be `str` or `path` so that you can give a derivation directly and don’t have to use `toString`
