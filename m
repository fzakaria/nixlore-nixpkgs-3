From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-wlrobs: 20191008 -> 20200111
Date: Sat, 25 Jan 2020 21:02:11 +0000
Message-ID: <77565.rc370955812@nixpkgs.nixlore.dev>
In-Reply-To: <77565.rc370955692@nixpkgs.nixlore.dev>
References: <77565@nixpkgs.nixlore.dev> <77565.rc370955692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77565#discussion_r370955812
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/wlrobs.nix b/pkgs/applications/video/obs-studio/wlrobs.nix
> @@ -5,28 +5,33 @@
> [...]
>  
>    installPhase = ''
>      mkdir -p $out/share/obs/obs-plugins/wlrobs/bin/64bit
>      cp ./libwlrobs.so $out/share/obs/obs-plugins/wlrobs/bin/64bit/
>    '';
>  
> +  mesonFlags = [
> +    "-Duse_dmabuf=${if dmabufSupport then "true" else "false"}"

It's a new back-end (that is supposed to have better performance). It doesn't support all the features (such as resizing and moving on obs) and it isn't enabled by default by meson so I disabled it.
