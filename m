From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saleae-logic: 1.2.10 -> 1.2.28
Date: Sat, 12 Jan 2019 22:34:24 +0000
Message-ID: <53844.rc247328157@nixpkgs.nixlore.dev>
In-Reply-To: <53844.patch.8434b51224c3@nixpkgs.nixlore.dev>
References: <53844@nixpkgs.nixlore.dev> <53844.patch.8434b51224c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53844#discussion_r247328157
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/saleae-logic/default.nix b/pkgs/development/tools/misc/saleae-logic/default.nix
> @@ -9,38 +9,31 @@
> [...]
>      glib libSM libICE gtk2 libXext libXft fontconfig libXrender libXfixes libX11
>      libXi libXrandr libXcursor freetype libXinerama libxcb zlib stdenv.cc.cc.lib
> +    dbus
>    ];
>  
>  in
>  
> +assert stdenv.system == "x86_64-linux";

stdenv.system is deprecated since NixOS 18.09 (e.g. see 2c2f1e37d4374ea61caefd9389927ea03df4ce31). Here we should replace it with stdenv.hostPlatform.system.
