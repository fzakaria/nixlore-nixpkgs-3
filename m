From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openjdk: enable bootstrapping on ARM
Date: Mon, 19 Aug 2019 18:38:41 +0000
Message-ID: <65247.rc315354729@nixpkgs.nixlore.dev>
In-Reply-To: <65247.patch.18e0f9d39fee@nixpkgs.nixlore.dev>
References: <65247@nixpkgs.nixlore.dev> <65247.patch.18e0f9d39fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65247#discussion_r315354729
X-GitHub-Login: matthewbauer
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

Since this is an optional dependency, we should have a flag that is something like ```withValgrind```. Also the meta.available check is not so good because it also takes into account allowBroken. Instead, we should use ```lib.any (lib.meta.platformMatch stdenv.hostPlatform) valgrind-light.meta.platforms```
