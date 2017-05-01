From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimp: fix all plugins build
Date: Mon, 01 May 2017 16:30:27 +0000
Message-ID: <25393.rc114150374@nixpkgs.nixlore.dev>
In-Reply-To: <25393.patch.db8243566004@nixpkgs.nixlore.dev>
References: <25393@nixpkgs.nixlore.dev> <25393.patch.db8243566004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25393#discussion_r114150374
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
> @@ -156,7 +159,7 @@ rec {
>        Filters/Enhance/Wavelet sharpen
>      */
>      name = "wavelet-sharpen-0.1.2";
> -    buildInputs = [ gimp ] ++ gimp.nativeBuildInputs;
> +    buildInputs = with pkgs; [ intltool ];

same here.
