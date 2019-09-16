From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Flake support
Date: Mon, 16 Sep 2019 15:09:18 +0000
Message-ID: <68897.rc324730079@nixpkgs.nixlore.dev>
In-Reply-To: <68897.patch.a1fa9e65cab8@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev> <68897.patch.a1fa9e65cab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897#discussion_r324730079
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -0,0 +1,50 @@
> +{
> +  epoch = 201909;
> +
> +  description = "A collection of packages for the Nix package manager";
> +
> +  outputs = { self }:
> +    let
> +      pkgs = import ./. { system = "x86_64-linux"; };

does this mean we currently can't use the nixpkgs flake from any non-x86 system?
