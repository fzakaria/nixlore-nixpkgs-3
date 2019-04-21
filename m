From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neopg: 0.0.4 -> 0.0.6
Date: Sun, 21 Apr 2019 09:00:55 +0000
Message-ID: <59942.rc277159917@nixpkgs.nixlore.dev>
In-Reply-To: <59942.patch.81176f43146d@nixpkgs.nixlore.dev>
References: <59942@nixpkgs.nixlore.dev> <59942.patch.81176f43146d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59942#discussion_r277159917
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/neopg/default.nix b/pkgs/tools/security/neopg/default.nix
> @@ -28,10 +28,11 @@ stdenv.mkDerivation rec {
> [...]
> +  dontUseCmakeBuildDir = true;
>  
> -  postInstall = ''
> -    mkdir -p $out/bin
> -    cp src/neopg $out/bin/neopg
> +  preCheck = ''
> +    find | grep '\.so'
> +    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$(pwd)/3rdparty/googletest/googletest:$(pwd)/neopg

Is the `:$(pwd)/neopg` required for tests to pass? It'd sound weird to me that it's necessary for tests but not for things to work, though I haven't actually tested it.
