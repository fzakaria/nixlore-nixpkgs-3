From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openorienteering-mapper: 0.8.1 -> 0.8.1.2 and fix templates
Date: Fri, 06 Apr 2018 23:26:30 +0000
Message-ID: <38526.rc179896709@nixpkgs.nixlore.dev>
In-Reply-To: <38526.rc179894531@nixpkgs.nixlore.dev>
References: <38526@nixpkgs.nixlore.dev> <38526.rc179894531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38526#discussion_r179896709
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/openorienteering-mapper/default.nix b/pkgs/applications/gis/openorienteering-mapper/default.nix
> @@ -47,8 +48,10 @@ stdenv.mkDerivation rec {
>      stdenv.lib.optionalString stdenv.isDarwin ''
>      # Fixes "This application failed to start because it could not find or load the Qt
>      # platform plugin "cocoa"."
> +    echo ${qtimageformats}/${qtbase.qtPluginPrefix}

Woops, removed that now. Thanks.
