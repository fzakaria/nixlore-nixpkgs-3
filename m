From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxMac: fixed main compile on 10.6
Date: Mon, 26 Dec 2016 12:06:47 +0000
Message-ID: <21410.rc93863228@nixpkgs.nixlore.dev>
In-Reply-To: <21410.patch.21bf5c4865e0@nixpkgs.nixlore.dev>
References: <21410@nixpkgs.nixlore.dev> <21410.patch.21bf5c4865e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21410#discussion_r93863228
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxGTK-2.8/default.nix b/pkgs/development/libraries/wxGTK-2.8/default.nix
> @@ -17,7 +18,8 @@ stdenv.mkDerivation rec {
>    };
>  
>    buildInputs = [ gtk2 libXinerama libSM libXxf86vm xf86vidmodeproto gstreamer gst_plugins_base GConf libX11 cairo ]
> -    ++ optional withMesa mesa;
> +    ++ optional withMesa mesa
> +    ++ optionals stdenv.isDarwin [Carbon Cocoa CoreServices];

whitespace
