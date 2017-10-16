From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: init at 0.1.1
Date: Mon, 16 Oct 2017 15:38:26 +0000
Message-ID: <30409.rc144883890@nixpkgs.nixlore.dev>
In-Reply-To: <30409.rc144725565@nixpkgs.nixlore.dev>
References: <30409@nixpkgs.nixlore.dev> <30409.rc144725565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30409#discussion_r144883890
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openrct2/default.nix b/pkgs/games/openrct2/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  configurePhase = ''
> +    mkdir ${sourceRoot}/build
> +    mkdir ${sourceRoot}/usr
> +
> +    cd ${sourceRoot}/build
> +    cmake -DCMAKE_BUILD_TYPE=RELWITHDEBINFO \
> +      -DDOWNLOAD_TITLE_SEQUENCES=OFF \
> +      -DCMAKE_INSTALL_PREFIX=$out \

It seems like one can't write `$out` in `cmakeFlags`. The workarounds I found in the nixpkgs where working with adding this cmake-flag as a command in `preConfigure` which seems quite ugly for me.
