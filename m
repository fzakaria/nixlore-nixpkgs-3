From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Flake support
Date: Thu, 26 Sep 2019 22:07:12 +0000
Message-ID: <68897.rc328846810@nixpkgs.nixlore.dev>
In-Reply-To: <68897.rc324730079@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev> <68897.rc324730079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897#discussion_r328846810
X-GitHub-Login: matthewbauer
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

Can't we use builtins.currentSystem?
