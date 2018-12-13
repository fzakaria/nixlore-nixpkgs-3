From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heaptrack: wrap GUI for QT plugins
Date: Thu, 13 Dec 2018 21:32:03 +0000
Message-ID: <51597.rc241568782@nixpkgs.nixlore.dev>
In-Reply-To: <51597.patch.3047b3991d27@nixpkgs.nixlore.dev>
References: <51597@nixpkgs.nixlore.dev> <51597.patch.3047b3991d27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51597#discussion_r241568782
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

Have you tried to install `heaptrack_gui` in your nix profile?
