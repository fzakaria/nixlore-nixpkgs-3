From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Tue, 22 Dec 2026 14:42:36 +0000
Message-ID: <550761.rc5018899220@nixpkgs.nixlore.dev>
In-Reply-To: <550761.patch.93de845f2573@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.patch.93de845f2573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r5018899220
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222144236.YMwVC7sF06DRED48XQuK7GX7PitMRDdw8TXs-mlxzpg@z>

> diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
> @@ -69,6 +117,14 @@ stdenv.mkDerivation (
>      dontWrapQtApps = args.dontWrapQtApps or true;
>  
>      __structuredAttrs = true;
> +
> +    # Tell everything built against this module where to find the CMake packages
> +    # of its build tools, see the hook for details.
> +    setupHook = ./hooks/qt-cmake-tools-hook.sh;

It might be nicer to use `replaceVars` explicitly instead of putting stuff into `env` to make the automagical substitution happen?
