From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: make GTK depend on gsettings_desktop_schemas
Date: Tue, 21 Nov 2017 11:58:47 +0000
Message-ID: <31891.rc152253949@nixpkgs.nixlore.dev>
In-Reply-To: <31891.r78085411@nixpkgs.nixlore.dev>
References: <31891@nixpkgs.nixlore.dev> <31891.r78085411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31891#discussion_r152253949
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [ intltool file openssl curl libevent zlib ]
> -    ++ optionals enableGTK3 [ gtk3 makeWrapper ]
> +    ++ optionals enableGTK3 [ gtk3 wrapGAppsHook ]

Preferably, the hook would be added to `nativeBuildInputs`.
