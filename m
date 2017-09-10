From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yabar: minor derivation improvements
Date: Sun, 10 Sep 2017 18:23:59 +0000
Message-ID: <29184.rc137956444@nixpkgs.nixlore.dev>
In-Reply-To: <29184.patch.178251001a65@nixpkgs.nixlore.dev>
References: <29184@nixpkgs.nixlore.dev> <29184.patch.178251001a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29184#discussion_r137956444
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/yabar/default.nix b/pkgs/applications/window-managers/yabar/default.nix
> @@ -1,38 +1,49 @@
> [...]
> +, xcbutilwm, alsaLib, wirelesstools, asciidoc, libxslt, makeWrapper
> +, configFile ? null, lib
> +}:
>  
>  stdenv.mkDerivation rec {
>    name    = "yabar-${version}";
> -  version = "0.4.0";
> +  version = "2017-09-09";

I'd suggest introducing a package `yabar-unstable` that tracks the git version and leave the existing `yabar` package at the released version.
