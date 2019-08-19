From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openjdk: enable bootstrapping on ARM
Date: Mon, 19 Aug 2019 22:53:44 +0000
Message-ID: <65247.rc315445044@nixpkgs.nixlore.dev>
In-Reply-To: <65247.rc315354729@nixpkgs.nixlore.dev>
References: <65247@nixpkgs.nixlore.dev> <65247.rc315354729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65247#discussion_r315445044
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdrm/default.nix b/pkgs/development/libraries/libdrm/default.nix
> @@ -12,7 +12,8 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" "bin" ];
>  
>    nativeBuildInputs = [ pkgconfig meson ninja ];
> -  buildInputs = [ libpthreadstubs libpciaccess valgrind-light ];
> +  buildInputs = [ libpthreadstubs libpciaccess ]
> +    ++ lib.optional valgrind-light.meta.available valgrind-light;

That check does not work because `valgrind` uses `meta.badPlatforms`.
