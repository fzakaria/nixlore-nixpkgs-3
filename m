From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xorg: allow overriding via overrideScope'
Date: Sun, 19 Aug 2018 14:25:15 +0000
Message-ID: <45328.rc211104779@nixpkgs.nixlore.dev>
In-Reply-To: <45328.patch.88cd633ea4de@nixpkgs.nixlore.dev>
References: <45328@nixpkgs.nixlore.dev> <45328.patch.88cd633ea4de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45328#discussion_r211104779
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -98,243 +99,247 @@ in
> [...]
>      configureFlags = attrs.configureFlags or []
>        ++ malloc0ReturnsNullCrossFlag;
>      # the include files need ft2build.h, and Requires.private isn't enough for us
>      postInstall = ''
>        sed "/^Requires:/s/$/, freetype2/" -i "$dev/lib/pkgconfig/xft.pc"
>      '';
> -  };
> +    passthru = {

The generated file no longer applies `// { inherit $buildInputs; }` to each package. Qt3 relies on being able to access `libXft.freetype` and `libXft.fontconfig`. Updated to `passthru`.
