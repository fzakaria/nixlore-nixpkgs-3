From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatterino2: fix install on macOS
Date: Mon, 03 Feb 2020 04:34:59 +0000
Message-ID: <79067.rc373919251@nixpkgs.nixlore.dev>
In-Reply-To: <79067.rc373834087@nixpkgs.nixlore.dev>
References: <79067@nixpkgs.nixlore.dev> <79067.rc373834087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79067#discussion_r373919251
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
> @@ -10,8 +10,15 @@ mkDerivation rec {
>      sha256 = "0i2385hamhd9i7jdy906cfrd81cybw524j92l87c8pzrkxphignk";
>      fetchSubmodules = true;
>    };
> -  nativeBuildInputs = [ qmake pkgconfig ];
> +  nativeBuildInputs = [ qmake pkgconfig wrapQtAppsHook ];

> It's not implied, the deriver adds the dependency by design

That's what I meant when I said "the dependency is implied". The dependency is implied when using mkDerivation from pkgs/development/libraries/qt-5/mkDerivation.nix (instead of stdenv.mkDerivation).

On line 20, we call wrapQtApp in postFixup (on Darwin). wrapQtApp requires a dependency on wrapQtAppsHook. That's why I added the dependency here on line 13. If expressing the dependency here is a bug, let me know so I can remove it. My current understanding is that expressing the dependency here is merely *optional*.
