From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dolphinEmuMaster: Enable Darwin building
Date: Mon, 13 Nov 2017 17:57:53 +0000
Message-ID: <31546.rc150616776@nixpkgs.nixlore.dev>
In-Reply-To: <31546.patch.f6d415acbc30@nixpkgs.nixlore.dev>
References: <31546@nixpkgs.nixlore.dev> <31546.patch.f6d415acbc30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31546#discussion_r150616776
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dolphin-emu/master.nix b/pkgs/misc/emulators/dolphin-emu/master.nix
> @@ -1,30 +1,57 @@
> [...]
> +  ] ++ stdenv.lib.optionals (!dolphin-qtgui)  [ "-DENABLE_QT2=False" ]
> +    ++ stdenv.lib.optionals stdenv.isDarwin [ "-DOSX_USE_DEFAULT_SEARCH_PATH=True" ];
>  
>    enableParallelBuilding = true;
>  
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ gcc cmake bluez ffmpeg libao mesa gtk2 glib pcre
> +  nativeBuildInputs = [ cmake gcc pkgconfig ];

why is gcc in here?
