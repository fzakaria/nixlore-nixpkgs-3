From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xournal: Darwin support
Date: Tue, 27 Dec 2016 12:04:18 +0000
Message-ID: <21400.rc93924663@nixpkgs.nixlore.dev>
In-Reply-To: <21400.patch.346c1db2ac33@nixpkgs.nixlore.dev>
References: <21400@nixpkgs.nixlore.dev> <21400.patch.346c1db2ac33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21400#discussion_r93924663
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/xournal/default.nix b/pkgs/applications/graphics/xournal/default.nix
> @@ -47,11 +49,11 @@ stdenv.mkDerivation rec {
> [...]
>      homepage = http://xournal.sourceforge.net/;
>      description = "Note-taking application (supposes stylus)";
> -    maintainers = [ stdenv.lib.maintainers.guibert ];
> -    license = stdenv.lib.licenses.gpl2;
> -    platforms = stdenv.lib.platforms.linux;
> +    maintainers = [ maintainers.guibert ];
> +    license = licenses.gpl2;
> +    platforms = with platforms; [ linux darwin ];

Attributes in platforms [are lists](https://github.com/NixOS/nixpkgs/blob/master/lib/platforms.nix) so this will result in nested lists: `[ [ "i686-linux" ... ] [ "x86_64-darwin" ] ]`
