From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wrapGAppsHook: add wrapGApp helper
Date: Tue, 10 Sep 2019 15:53:15 +0000
Message-ID: <68402.rc322826050@nixpkgs.nixlore.dev>
In-Reply-To: <68402.patch.9b6789de7386@nixpkgs.nixlore.dev>
References: <68402@nixpkgs.nixlore.dev> <68402.patch.9b6789de7386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68402#discussion_r322826050
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/zbar/default.nix b/pkgs/tools/graphics/zbar/default.nix
> @@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
>    dontWrapGApps = true;
>  
>    postFixup = lib.optionalString enableVideo ''
> -    wrapProgram "$out/bin/zbarcam-gtk" "''${gappsWrapperArgs[@]}"
> +    wrapGApp "$out/bin/zbarcam-gtk"

wrapGAppsHook isn't in nativeBuildInputs
