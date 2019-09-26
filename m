From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Flake support
Date: Thu, 26 Sep 2019 22:12:57 +0000
Message-ID: <68897.rc328848390@nixpkgs.nixlore.dev>
In-Reply-To: <68897.patch.a1fa9e65cab8@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev> <68897.patch.a1fa9e65cab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897#discussion_r328848390
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -0,0 +1,50 @@
> [...]
> +      packages = {
> +        inherit (pkgs) hello nix fuse nlohmann_json boost firefox;
> +      };
> +
> +      legacyPackages = pkgs;
> +
> +      nixosModules = {
> +        notDetected = ./nixos/modules/installer/scan/not-detected.nix;

Why include this?
