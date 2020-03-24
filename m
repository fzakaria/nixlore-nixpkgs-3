From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwave: fix VST SDK and Qt plugins
Date: Tue, 24 Mar 2020 07:42:46 +0000
Message-ID: <82380.rc396952427@nixpkgs.nixlore.dev>
In-Reply-To: <82380.patch.1a43ed49dac5@nixpkgs.nixlore.dev>
References: <82380@nixpkgs.nixlore.dev> <82380.patch.1a43ed49dac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82380#discussion_r396952427
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwave/default.nix b/pkgs/applications/audio/airwave/default.nix
> @@ -42,7 +41,7 @@ multiStdenv.mkDerivation {
>  
>    src = airwave-src;
>  
> -  nativeBuildInputs = [ cmake makeWrapper ];
> +  nativeBuildInputs = [ cmake makeWrapper qt5.wrapQtAppsHook ];
>  
>    buildInputs = [ file libX11 qt5.qtbase wine-xembed ];

we should never reference `qt5` directly, and instead should use the `libsForQt5.callPackage` function to bring all attributes within `qt5` into scope.
