From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove stdenv.isCross
Date: Thu, 02 Aug 2018 20:34:51 +0000
Message-ID: <44367.rc207364546@nixpkgs.nixlore.dev>
In-Reply-To: <44367.rc207360608@nixpkgs.nixlore.dev>
References: <44367@nixpkgs.nixlore.dev> <44367.rc207360608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44367#discussion_r207364546
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -69,7 +68,9 @@ in python3Packages.buildPythonApplication rec {
>    # checkInputs = [ ninja pkgconfig ];
>    # checkPhase = "python ./run_project_tests.py";
>  
> -  inherit (stdenv) cc isCross;
> +  inherit (stdenv) cc;
> +
> +  isCross = stdenv.buildPlatform != stdenv.hostPlatform;

Eh it can't be that much better until upstream changes per my above response.
