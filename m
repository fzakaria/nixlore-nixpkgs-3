From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatterino2: fix install on macOS
Date: Sun, 02 Feb 2020 21:32:35 +0000
Message-ID: <79067.rc373876941@nixpkgs.nixlore.dev>
In-Reply-To: <79067.rc373834087@nixpkgs.nixlore.dev>
References: <79067@nixpkgs.nixlore.dev> <79067.rc373834087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79067#discussion_r373876941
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

I understand that the dependency is implied. I think it's clearer if the dependency is explicit, though.
