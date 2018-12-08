From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Initial VDR integration
Date: Sat, 08 Dec 2018 23:29:18 +0000
Message-ID: <32050.rc240019518@nixpkgs.nixlore.dev>
In-Reply-To: <32050.patch.e7845101eaba@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev> <32050.patch.e7845101eaba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050#discussion_r240019518
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23004,6 +23004,32 @@ in
> [...]
> +      ++ optional (config.vdr.enableServiceDemo or false) servicedemo
> +      ++ optional (config.vdr.enableSkinCurses or false) skincurses
> +      ++ optional (config.vdr.enableVAApiDevice or false) vaapidevice
> +      ++ optional (config.vdr.enableStatus or false) status
> +      ++ optional (config.vdr.enableSvdrpDemo or false) svdrpdemo
> +      ++ optional (config.vdr.enableText2Skin or false) text2skin
> +      ++ optional (config.vdr.enableVnsiServer or false) vnsiserver
> +      );

Instead of so many options cannot users just pass them to `vdrPlugins { plugins = [];}`?
