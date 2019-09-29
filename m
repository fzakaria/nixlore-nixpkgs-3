From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: allow static compilation
Date: Sun, 29 Sep 2019 17:30:54 +0000
Message-ID: <70024.rc329362177@nixpkgs.nixlore.dev>
In-Reply-To: <70024.rc329362087@nixpkgs.nixlore.dev>
References: <70024@nixpkgs.nixlore.dev> <70024.rc329362087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70024#discussion_r329362177
X-GitHub-Login: domenkozar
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

Since it can't compile it seems better to do it in the package rather than at call time.
