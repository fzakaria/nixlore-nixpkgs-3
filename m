From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] testdisk: deduplicating testdisk/photorec
Date: Tue, 01 Oct 2019 13:23:15 +0000
Message-ID: <69945.rc330053611@nixpkgs.nixlore.dev>
In-Reply-To: <69945.patch.bda58c465d57@nixpkgs.nixlore.dev>
References: <69945@nixpkgs.nixlore.dev> <69945.patch.bda58c465d57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69945#discussion_r330053611
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/testdisk/default.nix b/pkgs/tools/system/testdisk/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  ++ stdenv.lib.optional enableJpeg libjpeg
> +  ++ stdenv.lib.optional enableZlib zlib
> +  ++ stdenv.lib.optional enableNtfs ntfs3g
> +  ++ stdenv.lib.optional enableExtFs e2fsprogs
> +  ++ stdenv.lib.optional enableEwf libewf
> +  ++ stdenv.lib.optional enableQt [ qtbase qttools qwt ];
> +
> +  nativeBuildInputs = stdenv.lib.optional enableQt [ wrapQtAppsHook ];

Isn't  wrapQtAppsHook only necessary when not using the qt-specific mkDerivation?
