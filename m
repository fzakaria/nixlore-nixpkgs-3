From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pioneer: update to 20190203
Date: Mon, 13 May 2019 10:25:29 +0000
Message-ID: <58682.rc283280472@nixpkgs.nixlore.dev>
In-Reply-To: <58682.patch.9e2a22ae8739@nixpkgs.nixlore.dev>
References: <58682@nixpkgs.nixlore.dev> <58682.patch.9e2a22ae8739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58682#discussion_r283280472
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pioneer/default.nix b/pkgs/games/pioneer/default.nix
> @@ -1,29 +1,32 @@
> [...]
> -  NIX_CFLAGS_COMPILE = [
> -    "-I${SDL2}/include/SDL2"
> +  buildInputs = [
> +    curl libsigcxx SDL2 SDL2_image freetype libvorbis libpng
> +    assimp libGLU_combined glew
>    ];
>  
> +  #NIX_CFLAGS_COMPILE = [

Please simply remove instead of commenting out
