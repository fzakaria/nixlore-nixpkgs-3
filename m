From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texmaker: use wrapQtAppsHook
Date: Tue, 22 Oct 2019 14:30:43 +0000
Message-ID: <71675.rc337553243@nixpkgs.nixlore.dev>
In-Reply-To: <71675.patch.97f734a4f15f@nixpkgs.nixlore.dev>
References: <71675@nixpkgs.nixlore.dev> <71675.patch.97f734a4f15f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71675#discussion_r337553243
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/texmaker/default.nix b/pkgs/applications/editors/texmaker/default.nix
> @@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    buildInputs = [ qtbase qtscript poppler zlib ];
> -  nativeBuildInputs = [ pkgconfig poppler qmake ];
> +  nativeBuildInputs = [ pkgconfig poppler qmake wrapQtAppsHook ];

I think you do not need both. Using Qt5's make derivation should be sufficient.
