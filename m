From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix electron crash when using file chooser dialog
Date: Wed, 27 Mar 2019 06:54:11 +0000
Message-ID: <55057.rc269424483@nixpkgs.nixlore.dev>
In-Reply-To: <55057.rc269424346@nixpkgs.nixlore.dev>
References: <55057@nixpkgs.nixlore.dev> <55057.rc269424346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55057#discussion_r269424483
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/default.nix b/pkgs/development/tools/electron/default.nix
> @@ -51,7 +59,8 @@ let
>          $out/lib/electron/electron
>  
>        wrapProgram $out/lib/electron/electron \
> -        --prefix LD_PRELOAD : ${stdenv.lib.makeLibraryPath [ libXScrnSaver ]}/libXss.so.1
> +        --prefix LD_PRELOAD : ${stdenv.lib.makeLibraryPath [ libXScrnSaver ]}/libXss.so.1 \
> +        "''${gappsWrapperArgs[@]}"

Never mind, we are running `fixupPhase` manually.
