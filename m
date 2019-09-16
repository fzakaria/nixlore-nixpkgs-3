From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Neovim: 0.3.8 -> 0.4.2
Date: Mon, 16 Sep 2019 08:39:32 +0000
Message-ID: <68882.rc324560055@nixpkgs.nixlore.dev>
In-Reply-To: <68882.patch.93e25e8b00dc@nixpkgs.nixlore.dev>
References: <68882@nixpkgs.nixlore.dev> <68882.patch.93e25e8b00dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68882#discussion_r324560055
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -273,9 +276,21 @@ with super;
> [...]
> +  luv-dev = super.luv.override({
>      propagatedBuildInputs = [
>        pkgs.libuv
>      ];
> +    preBuild = ''
> +     sed -i 's,\(option(WITH_SHARED_LIBUV.*\)OFF,\1ON,' CMakeLists.txt
> +     sed -i 's,\(option(BUILD_MODULE.*\)ON,\1OFF,' CMakeLists.txt
> +     sed -i 's,$''+''{INSTALL_INC_DIR},${placeholder "out"}/include/luv,' CMakeLists.txt

can't we use substituteAll instead ? better use nix abstraction tools.
