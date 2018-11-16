From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: fix file dialog crash
Date: Fri, 16 Nov 2018 20:32:53 +0000
Message-ID: <50450.rc234339219@nixpkgs.nixlore.dev>
In-Reply-To: <50450.patch.465709296647@nixpkgs.nixlore.dev>
References: <50450@nixpkgs.nixlore.dev> <50450.patch.465709296647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50450#discussion_r234339219
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
> @@ -83,7 +85,9 @@ in stdenv.mkDerivation rec {
>      dontBuild = true;
>      dontPatchELF = true;
>  
> -    nativeBuildInputs = [ dpkg ];
> +    nativeBuildInputs = [ dpkg wrapGAppsHook ];
> +
> +    buildInputs = [ glib gnome3.gsettings_desktop_schemas ];

I think you'll need `gnome3.defaultIconTheme` too to have these icons in `XDG_DATA_DIRS`
