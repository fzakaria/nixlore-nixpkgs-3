From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 13:30:12 +0000
Message-ID: <550761.rc3743949600@nixpkgs.nixlore.dev>
In-Reply-To: <550761.rc3743797221@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.rc3743797221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3743949600
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809133012.Vgp-8JP0fggEmS-RZBE3GsLhHTZnMevofxQWjeFGvok@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
> @@ -64,12 +64,15 @@ qtModule {
> [...]
>  
> -  env = {
> -    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-include AudioToolbox/AudioToolbox.h";
> -    NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-framework AudioToolbox";
> +  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    NIX_CFLAGS_COMPILE = "-include AudioToolbox/AudioToolbox.h";
> +    NIX_LDFLAGS = "-framework AudioToolbox";
>    };

Not quite no-op (it changes empty strings into unset) but I see your point and I will split this off.
