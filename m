From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heaptrack: wrap GUI for QT plugins
Date: Thu, 13 Dec 2018 23:30:47 +0000
Message-ID: <51597.rc241599707@nixpkgs.nixlore.dev>
In-Reply-To: <51597.rc241568782@nixpkgs.nixlore.dev>
References: <51597@nixpkgs.nixlore.dev> <51597.rc241568782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51597#discussion_r241599707
X-GitHub-Login: bhipple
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

Indeed, it works just fine when impurely installed and run through a user profile.  However, with this change it also works when package is used outside of a `nix-env`.
