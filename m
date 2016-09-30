From: "artuuge" <artuuge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp_ethereum: 1.2.9 -> 1.3.0
Date: Fri, 30 Sep 2016 20:18:24 +0000
Message-ID: <19009.rc81410554@nixpkgs.nixlore.dev>
In-Reply-To: <19009.rc81340051@nixpkgs.nixlore.dev>
References: <19009@nixpkgs.nixlore.dev> <19009.rc81340051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19009#discussion_r81410554
X-GitHub-Login: artuuge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cpp-ethereum/default.nix b/pkgs/applications/misc/cpp-ethereum/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    mkdir -p Build/Install
> +    pushd Build
> +
> +    cmake .. -DCMAKE_INSTALL_PREFIX=$(pwd)/Install $cmakeFlags
> +  '';
> +
> +  buildPhase = ''
> +    make -j $(nproc)

Okay, `nproc` is removed.
