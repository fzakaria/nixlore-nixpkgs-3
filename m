From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 12:33:16 +0000
Message-ID: <550761.rc3743797221@nixpkgs.nixlore.dev>
In-Reply-To: <550761.patch.4c726c98a2a4@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.patch.4c726c98a2a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3743797221
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809123316.LHOiQypmUm0whe4QIp24Cp1ZEdm9P1HQN5Dpk8kWlqQ@z>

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

Please put this no-op change in a separate commit.
