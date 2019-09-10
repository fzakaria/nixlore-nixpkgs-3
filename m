From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wrapGAppsHook: add wrapGApp helper
Date: Tue, 10 Sep 2019 15:56:11 +0000
Message-ID: <68402.rc322827490@nixpkgs.nixlore.dev>
In-Reply-To: <68402.rc322826050@nixpkgs.nixlore.dev>
References: <68402@nixpkgs.nixlore.dev> <68402.rc322826050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68402#discussion_r322827490
X-GitHub-Login: jtojnar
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

Bah, missed that when rebasing #68389
