From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fmtlib: add pkgconfig
Date: Wed, 24 Oct 2018 08:06:56 +0000
Message-ID: <48960.rc227681338@nixpkgs.nixlore.dev>
In-Reply-To: <48960.patch.65e103c48213@nixpkgs.nixlore.dev>
References: <48960@nixpkgs.nixlore.dev> <48960.patch.65e103c48213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48960#discussion_r227681338
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -17,6 +18,15 @@ stdenv.mkDerivation rec {
> [...]
>                   "-DBUILD_SHARED_LIBS=${if enableShared then "ON" else "OFF"}" ];
> +  postInstall = ''
> +    mkdir -pv $out/lib/pkgconfig
> +    cd $src
> +    cd /build/source
> +    pc="fmt.pc"
> +    substituteInPlace "$pc" --replace "@out@" "$out"
> +    substituteInPlace "$pc" --replace "@version@" "${version}"

You can use `substituteAll` here which does the '@variable@' substitution out of the box.
