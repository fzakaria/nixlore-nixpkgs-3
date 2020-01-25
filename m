From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-wlrobs: 20191008 -> 20200111
Date: Sat, 25 Jan 2020 21:00:07 +0000
Message-ID: <77565.rc370955692@nixpkgs.nixlore.dev>
In-Reply-To: <77565.patch.f0baa13bec31@nixpkgs.nixlore.dev>
References: <77565@nixpkgs.nixlore.dev> <77565.patch.f0baa13bec31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77565#discussion_r370955692
X-GitHub-Login: grahamc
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

What does this do, and why do we default it to off?
