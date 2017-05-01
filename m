From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimp: fix all plugins build
Date: Mon, 01 May 2017 16:30:35 +0000
Message-ID: <25393.rc114150391@nixpkgs.nixlore.dev>
In-Reply-To: <25393.patch.db8243566004@nixpkgs.nixlore.dev>
References: <25393@nixpkgs.nixlore.dev> <25393.patch.db8243566004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25393#discussion_r114150391
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
> @@ -169,7 +172,7 @@ rec {
>         Layer/Liquid Rescale
>      */
>      name = "lqr-plugin-0.6.1";
> -    buildInputs = [ pkgconfig libLQR gimp ] ++ gimp.nativeBuildInputs;
> +    buildInputs = with pkgs; [ intltool libLQR ];

same here.
