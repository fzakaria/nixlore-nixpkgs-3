From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: allow static compilation
Date: Sun, 29 Sep 2019 17:28:22 +0000
Message-ID: <70024.rc329362087@nixpkgs.nixlore.dev>
In-Reply-To: <70024.patch.c86af902f443@nixpkgs.nixlore.dev>
References: <70024@nixpkgs.nixlore.dev> <70024.patch.c86af902f443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70024#discussion_r329362087
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -17,8 +17,8 @@ common =
>    , stateDir
>    , confDir
>    , withLibseccomp ? lib.any (lib.meta.platformMatch stdenv.hostPlatform) libseccomp.meta.platforms, libseccomp
> -  , withAWS ? stdenv.isLinux || stdenv.isDarwin, aws-sdk-cpp
> -
> +  , withAWS ? !enableStatic && (stdenv.isLinux || stdenv.isDarwin), aws-sdk-cpp

Probably best to keep these options separate. There’s no reason for aws to not work statically, but it is broken currently.
