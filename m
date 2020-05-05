From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fira-code-symbols: 20160811 -> 20191205
Date: Tue, 05 May 2020 12:56:02 +0000
Message-ID: <75034.rc420086405@nixpkgs.nixlore.dev>
In-Reply-To: <75034.patch.bffeb3c859a6@nixpkgs.nixlore.dev>
References: <75034@nixpkgs.nixlore.dev> <75034.patch.bffeb3c859a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75034#discussion_r420086405
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fira-code/symbols.nix b/pkgs/data/fonts/fira-code/symbols.nix
> @@ -1,26 +1,36 @@
> [...]
> -  url = "https://github.com/tonsky/FiraCode/files/412440/FiraCode-Regular-Symbol.zip";
> +  nativeBuildInputs = [ fontforge pythonEnv fira-code ];
>  
> -  postFetch = ''
> -    mkdir -p $out/share/fonts
> -    unzip -j $downloadedFile -d $out/share/fonts/opentype
> -  '';
> +  phases = [ "buildPhase" "installPhase" ];

It's atypical to override the phases, typically it's fine to let the phases do nothing. Is setting phases necessary?
