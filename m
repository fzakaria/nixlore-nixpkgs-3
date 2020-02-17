From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rambox: don't build from sources
Date: Mon, 17 Feb 2020 21:22:12 +0000
Message-ID: <80370.rc380369887@nixpkgs.nixlore.dev>
In-Reply-To: <80370.patch.f5b761175fb7@nixpkgs.nixlore.dev>
References: <80370@nixpkgs.nixlore.dev> <80370.patch.f5b761175fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80370#discussion_r380369887
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
> @@ -1,52 +1,45 @@
> [...]
>      ln -s ${desktopItem}/share/applications/* $out/share/applications
> -    runHook postInstall
>    '';
>  
>    postFixup = ''
> -    makeWrapper ${electron}/bin/electron $out/bin/rambox \
> -      --add-flags "${rambox-bare} --without-update" \
> +    makeWrapper ${electron}/bin/electron $out/bin/ramboxpro \

Is it supposed to be called `ramboxpro` in both versions?
