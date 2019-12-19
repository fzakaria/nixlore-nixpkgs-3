From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: fix web login
Date: Thu, 19 Dec 2019 20:22:40 +0000
Message-ID: <76056.rc360092260@nixpkgs.nixlore.dev>
In-Reply-To: <76056.patch.c379dc736ee9@nixpkgs.nixlore.dev>
References: <76056@nixpkgs.nixlore.dev> <76056.patch.c379dc736ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76056#discussion_r360092260
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -81,7 +81,7 @@ in mkDerivation {
>      # Desktop File
>      cp ${desktopIntegration}/us.zoom.Zoom.desktop $out/share/applications
>      substituteInPlace $out/share/applications/us.zoom.Zoom.desktop \
> -        --replace "Exec=zoom" "Exec=$out/bin/zoom-us"
> +        --replace "Exec=zoom" "Exec=$out/share/zoom-us/ZoomLauncher"

Why does this have to change if you still provide `/bin/zoom-us`?
