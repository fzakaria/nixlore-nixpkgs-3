From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: init at 5.5.2
Date: Wed, 07 Feb 2018 23:17:52 +0000
Message-ID: <34681.rc166788335@nixpkgs.nixlore.dev>
In-Reply-To: <34681.patch.63a4cbfb4308@nixpkgs.nixlore.dev>
References: <34681@nixpkgs.nixlore.dev> <34681.patch.63a4cbfb4308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34681#discussion_r166788335
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    #substituteInPlace \
> +    #  $out/share/applications/masterpdfeditor4.desktop \
> +    #  --replace /opt/ $out/opt/
> +  '';
> +
> +  preFixup = let
> +    libPath = lib.makeLibraryPath [
> +      stdenv.cc.cc.lib

Add `pkgs.udev.lib` here and the you should be able to remove the `libudev.so.1` hack below.
