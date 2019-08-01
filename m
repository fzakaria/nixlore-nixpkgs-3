From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: use flathub desktop integration
Date: Thu, 01 Aug 2019 18:24:23 +0000
Message-ID: <65704.rc309835504@nixpkgs.nixlore.dev>
In-Reply-To: <65704.patch.2d307238defa@nixpkgs.nixlore.dev>
References: <65704@nixpkgs.nixlore.dev> <65704.patch.2d307238defa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65704#discussion_r309835504
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -22,12 +22,20 @@ let
> [...]
> +
>  in mkDerivation {
>    name = "zoom-us-${version}";
>  
>    src = srcs.${stdenv.hostPlatform.system};
>  
> -  nativeBuildInputs = [ autoPatchelfHook makeWrapper wrapQtAppsHook ];
> +  nativeBuildInputs = [ autoPatchelfHook ];

Thanks for this, I didn't realize `wrapQtAppsHook` is pulled in by `qt5.mkDerivation`.
