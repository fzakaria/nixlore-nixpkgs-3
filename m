From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: Fix my mistakes
Date: Wed, 29 Apr 2020 03:00:34 +0000
Message-ID: <86283.rc417041030@nixpkgs.nixlore.dev>
In-Reply-To: <86283.patch.38b084f621b5@nixpkgs.nixlore.dev>
References: <86283@nixpkgs.nixlore.dev> <86283.patch.38b084f621b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86283#discussion_r417041030
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -58,6 +59,10 @@ python3Packages.buildPythonApplication rec {
>  
>    setupHook = ./setup-hook.sh;
>  
> +  # Ensure there will always be a native C compiler when meson is used, as a
> +  # workaround until https://github.com/mesonbuild/meson/pull/6512 lands.
> +  depsHostHostPropagated = [ pkgsHostHost.stdenv.cc ];

Something tells me this is the first `depsHostHostPropagated` :joy:
