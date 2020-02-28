From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatterino2: unstable-2019-05-11 -> 2.1.7
Date: Fri, 28 Feb 2020 22:19:38 +0000
Message-ID: <79073.rc385948825@nixpkgs.nixlore.dev>
In-Reply-To: <79073.rc385894560@nixpkgs.nixlore.dev>
References: <79073@nixpkgs.nixlore.dev> <79073.rc385894560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79073#discussion_r385948825
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
> @@ -1,25 +1,33 @@
> [...]
> -    rev = "8c46cbf571dc8fd77287bf3186445ff52b1d1aaf";
> -    sha256 = "0i2385hamhd9i7jdy906cfrd81cybw524j92l87c8pzrkxphignk";
> +    rev = "v${version}";
> +    sha256 = "0bbdzainfa7hlz5p0jfq4y04i3wix7z3i6w193906bi4gr9wilpg";
>      fetchSubmodules = true;
>    };
> -  nativeBuildInputs = [ qmake pkgconfig ];
> +  nativeBuildInputs = [ qmake pkgconfig wrapQtAppsHook ];

This wasn't resolved, nor was the first one. It's unnecessary clutter to specify `wrapQtAppsHook` because it is automatically added when using the qt-specific deriver.

https://nixos.org/nixpkgs/manual/#sec-language-qt

 `wrapQtAppsHook` should be specified iff you cannot use the qt-specific deriver: "**If you cannot use mkDerivation** or mkDerivationWith above, include wrapQtAppsHook in nativeBuildInputs" (emphasis mine).
