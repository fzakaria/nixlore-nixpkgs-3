From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hopper: fix libxml2 dynamic linking issue
Date: Wed, 11 Dec 2019 18:20:30 +0000
Message-ID: <75522.rc356758100@nixpkgs.nixlore.dev>
In-Reply-To: <75522.patch.970e6452ed5f@nixpkgs.nixlore.dev>
References: <75522@nixpkgs.nixlore.dev> <75522.patch.970e6452ed5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75522#discussion_r356758100
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
> @@ -12,13 +27,13 @@ stdenv.mkDerivation rec {
> [...]
> +    qtbase
>    ];
>  
> -  nativeBuildInputs = [ pkgs.qt5.wrapQtAppsHook ];
> -
> -  qtWrapperArgs = [ ''--suffix LD_LIBRARY_PATH : ${ldLibraryPath}'' ];
> +  qtWrapperArgs = [
> +    ''--suffix LD_LIBRARY_PATH : ${ldLibraryPath}''

This is not correct use of `qtWrapperArgs`, it will break when _structuredAttrs are enabled. Also it is not a good idea to use `LD_LIBRARY_PATH` with programs that execute child processes (as I suspect debugging tool will), since it will apply to them to. I suggest adding the dependencies using patchelf, like the interpreter is, or using `autopatchELFHook`.
