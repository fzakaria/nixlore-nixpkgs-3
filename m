From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Neovim: 0.3.8 -> 0.4.2
Date: Mon, 16 Sep 2019 09:07:28 +0000
Message-ID: <68882.rc324570989@nixpkgs.nixlore.dev>
In-Reply-To: <68882.rc324560390@nixpkgs.nixlore.dev>
References: <68882@nixpkgs.nixlore.dev> <68882.rc324560390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68882#discussion_r324570989
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -273,9 +276,21 @@ with super;
>       sed -i 's,\(option(WITH_SHARED_LIBUV.*\)OFF,\1ON,' CMakeLists.txt
>       rm -rf deps/libuv
>      '';
> +  });
> +
> +  luv-dev = super.luv.override({

It was the case when I had tried building luv but maybe they improved it by now.
If it's a temporary package to work around luv "faulty" build system, it would be good to mention it
