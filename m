From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-fancy: unstable-2017-12-14 -> unstable-2018-08-27
Date: Mon, 08 Oct 2018 10:05:19 +0000
Message-ID: <47974.rc223310268@nixpkgs.nixlore.dev>
In-Reply-To: <47974.patch.c6eb2abd07ad@nixpkgs.nixlore.dev>
References: <47974@nixpkgs.nixlore.dev> <47974.patch.c6eb2abd07ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47974#discussion_r223310268
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/lock-fancy.nix b/pkgs/applications/window-managers/i3/lock-fancy.nix
> @@ -3,32 +3,34 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> -  rev = "3734fba160166006521e513f5734eb76ac6aa48f";
> -  name = "i3lock-fancy-unstable-2017-12-14_rev${builtins.substring 0 7 rev}";
> +  rev = "f2e9bdd1d27e761f0dca75b89329865545351d70";
> +  name = "i3lock-fancy-unstable-${version}";
> +  version = "2018-08-27_rev${builtins.substring 0 7 rev}";

Can we fix this to conform to the normal unstable scheme? The final package name should be "i3lock-fancy-unstable-2018-08-27"
