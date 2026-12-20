From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrgb: fix autostart path for xdg-autostart file
Date: Sun, 20 Dec 2026 11:58:46 +0000
Message-ID: <604378.rc4992837791@nixpkgs.nixlore.dev>
In-Reply-To: <604378.patch.639b72161c5c@nixpkgs.nixlore.dev>
References: <604378@nixpkgs.nixlore.dev> <604378.patch.639b72161c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604378#discussion_r4992837791
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220115846.6BLuaNPV6H-3OpgPKELCfhSOHRUDp44TnUVTDnArxMg@z>

> diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
> @@ -86,6 +89,11 @@ stdenv.mkDerivation (finalAttrs: {
>      "QT_TOOL.lrelease.binary=${lib.getDev qt6Packages.qttools}/bin/lrelease"
>    ];
>  
> +  # fix the autostart path to point to the wrapped binary instead of the original binary
> +  preFixup = ''
> +    qtWrapperArgs+=(--set-default OPENRGB_AUTOSTART_EXE "$out/bin/openrgb")

So: The generated ~/.config/autostart/OpenRGB.desktop will contain a store path. After an update or GC it can point at an old/deleted path; the app rewrites it when the new version runs, but autostart can break in between.

Can we just set  OPENRGB_AUTOSTART_EXE=openrgb instead?

Nextcloud-client has a similar patch. https://github.com/NixOS/nixpkgs/blob/4808036785c0fbdd178f11a6c381a90ec2bdda18/pkgs/by-name/ne/nextcloud-client/0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch
