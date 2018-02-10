From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: init at 5.5.2
Date: Sat, 10 Feb 2018 00:56:21 +0000
Message-ID: <34681.rc167381071@nixpkgs.nixlore.dev>
In-Reply-To: <34681.patch.63a4cbfb4308@nixpkgs.nixlore.dev>
References: <34681@nixpkgs.nixlore.dev> <34681.patch.63a4cbfb4308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34681#discussion_r167381071
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +      $out/share/postman/Postman
> +    patchelf --set-rpath "${libPath}" $out/share/postman/libnode.so
> +    patchelf --set-rpath "${libPath}" $out/share/postman/libffmpeg.so
> +
> +    wrapProgram $out/share/postman/Postman --prefix LD_LIBRARY_PATH : ${libPath}
> +  '';
> +
> +  desktopItem = makeDesktopItem {

You still need to actually use the `desktopItem` anywhere in your install phase. Usually that is done like this:

```bash
ln -s ${desktopItem}/share/applications/* $out/share/applications/
```

It might be a bit misleading since often that attribute is defined within the mkDerivation attribute set. In fact that is only possible since the attribute set has the `rec` keyword infront of it and somewhere in the phases `desktopItem` is references as noted before.
