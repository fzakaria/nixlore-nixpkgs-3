From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add more CMake flags
Date: Mon, 11 Mar 2019 13:58:36 +0000
Message-ID: <56391.rc264244032@nixpkgs.nixlore.dev>
In-Reply-To: <56391.rc264194076@nixpkgs.nixlore.dev>
References: <56391@nixpkgs.nixlore.dev> <56391.rc264194076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56391#discussion_r264244032
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -17,16 +17,13 @@ stdenv.mkDerivation rec {
> [...]
>    enableParallelBuilding = true;
>  
>    doCheck = true;
>    # preCheckHook ensures the test binaries can find libfmt.so.5
> -  preCheck = if enableShared
> -             then "export LD_LIBRARY_PATH=\"$PWD\""
> -             else "";
> +  preCheck = "export LD_LIBRARY_PATH=\"$PWD\"";

Yeah that makes sense to me. I'll leave of the BUILD_*_LIBS changes for now and just do the BUILD_TESTING change.
