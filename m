From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heaptrack: wrap GUI for QT plugins
Date: Tue, 18 Dec 2018 11:08:46 +0000
Message-ID: <51597.rc242494967@nixpkgs.nixlore.dev>
In-Reply-To: <51597.rc241568782@nixpkgs.nixlore.dev>
References: <51597@nixpkgs.nixlore.dev> <51597.rc241568782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51597#discussion_r242494967
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/heaptrack/default.nix b/pkgs/development/tools/profiling/heaptrack/default.nix
> @@ -17,10 +17,14 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [
> -    zlib boost libunwind elfutils sparsehash
> +    zlib boost libunwind elfutils sparsehash makeWrapper
>      qtbase kio kitemmodels threadweaver kconfigwidgets kcoreaddons kdiagram
>    ];
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/heaptrack_gui --set QT_PLUGIN_PATH ${qtbase}/${qtbase.qtPluginPrefix}

Setting `QT_PLUGIN_PATH` will break integration with desktop environments: https://github.com/NixOS/nixpkgs/issues/24256#issuecomment-328349797

This needs to be fixed in a central place.
