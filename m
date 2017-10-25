From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: 17.4 -> 17.6 and move to cmake
Date: Wed, 25 Oct 2017 09:35:44 +0000
Message-ID: <29830.rc146801748@nixpkgs.nixlore.dev>
In-Reply-To: <29830.rc146796667@nixpkgs.nixlore.dev>
References: <29830@nixpkgs.nixlore.dev> <29830.rc146796667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29830#discussion_r146801748
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
> @@ -16,133 +17,194 @@
> [...]
> +# - cmake is no longer in project/cmake
> +# - maybe we can remove auto{conf,make} and libtool from inputs
> +# - check if dbus support PR has been merged and add dbus as a buildInput
>  
>  let
> -  kodi_version = "17.4";
> +  kodiReleaseDate = "20170422";
> +  kodiVersion = "17.4";

@domenkozar - it's probably easier for everyone involved if I push the right branch...
