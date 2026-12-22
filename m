From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrgb: fix autostart path for xdg-autostart file
Date: Tue, 22 Dec 2026 04:27:10 +0000
Message-ID: <604378.rc5011705345@nixpkgs.nixlore.dev>
In-Reply-To: <604378.rc4992837791@nixpkgs.nixlore.dev>
References: <604378@nixpkgs.nixlore.dev> <604378.rc4992837791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604378#discussion_r5011705345
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
> @@ -86,6 +89,11 @@ stdenv.mkDerivation (finalAttrs: {
>      "QT_TOOL.lrelease.binary=${lib.getDev qt6Packages.qttools}/bin/lrelease"
>    ];
>  
> +  # fix the autostart path to point to the wrapped binary instead of the original binary
> +  preFixup = ''
> +    qtWrapperArgs+=(--set-default OPENRGB_AUTOSTART_EXE "$out/bin/openrgb")

Yeah, I think you can just return openrgb instead.
