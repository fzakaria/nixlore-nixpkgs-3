From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Mon, 25 May 2020 22:18:36 +0000
Message-ID: <88767.rc430086681@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429652683@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429652683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r430086681
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  '';
> +  installPhase = ''
> +    runHook preInstall && DESTDIR="$out" ninja -C _build install && runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    mkdir -p $out/bin
> +    cp _build/src/squeekboard $out/bin/

> There's a $out/usr/local/share/applications/sm.puri.Squeekboard.desktop generated with a non-absolute Exec=squeekboard, which probably needs to be fixed too.

I added a patch to substitute `Exec=squeekboard` 

> The weird /usr/local stuff probably is due to this derivation not using the meson and ninja setup hooks.

I'm trying to make it work without customizing the build/install phases
