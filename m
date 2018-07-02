From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pps-tools: init at v1.0.2, enable for chrony, gpsd, ntp
Date: Mon, 02 Jul 2018 22:27:35 +0000
Message-ID: <42889.rc199638500@nixpkgs.nixlore.dev>
In-Reply-To: <42889.patch.764c57a079f7@nixpkgs.nixlore.dev>
References: <42889@nixpkgs.nixlore.dev> <42889.patch.764c57a079f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42889#discussion_r199638500
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gpsd/default.nix b/pkgs/servers/gpsd/default.nix
> @@ -44,9 +45,16 @@ stdenv.mkDerivation rec {
>    buildPhase = ''
>      patchShebangs .
>      sed -e "s|systemd_dir = .*|systemd_dir = '$out/lib/systemd/system'|" -i SConstruct
> -    scons prefix="$out" leapfetch=no gpsd_user=${gpsdUser} gpsd_group=${gpsdGroup} \
> -        systemd=yes udevdir="$out/lib/udev" \
> -        python_libdir="$out/lib/${python2Packages.python.libPrefix}/site-packages"
> +    export CFLAGS="-I${pps-tools.dev}/include"

Add `pps-tools` to `buildInputs` instead.
