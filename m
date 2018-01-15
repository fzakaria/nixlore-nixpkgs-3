From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvncserver: reduce dependencies; only use systemd on linux
Date: Mon, 15 Jan 2018 08:17:34 +0000
Message-ID: <33652.rc161450430@nixpkgs.nixlore.dev>
In-Reply-To: <33652.patch.48bf2c3e817c@nixpkgs.nixlore.dev>
References: <33652@nixpkgs.nixlore.dev> <33652.patch.48bf2c3e817c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33652#discussion_r161450430
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvncserver/default.nix b/pkgs/development/libraries/libvncserver/default.nix
> @@ -32,11 +25,12 @@ stdenv.mkDerivation {
>    preConfigure = ''
>      sed -e 's@/usr/include/linux@${stdenv.cc.libc}/include/linux@g' -i configure
>    '';
> +  propagatedBuildInputs = [ zlib ];

If you are making `zlib` propagated, then it is not needed in normal `buildInputs`. And if you are splitting `buildInputs` already, `autoreconfHook` and `pkgconfig` are native (i.e. executed in the build-time), nowadays after all the cross-compilation work these go into `nativeBuildInputs`.
