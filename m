From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.1.5 -> 1.1.6
Date: Tue, 23 Jul 2019 23:49:31 +0000
Message-ID: <65315.rc306578967@nixpkgs.nixlore.dev>
In-Reply-To: <65315.patch.c4cebed811f8@nixpkgs.nixlore.dev>
References: <65315@nixpkgs.nixlore.dev> <65315.patch.c4cebed811f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65315#discussion_r306578967
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
> @@ -67,6 +78,13 @@ in stdenv.mkDerivation rec {
>        $out/lib/protonmail-bridge
>    '';
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/spectral \
> +      --set QML2_IMPORT_PATH "${qml2ImportPath}"

Why is this needed when we're using `wrapQtAppsHook`? The issue was most likely caused by none of the qt deps being in `buildInputs` so the hook couldn't collect anything.

Also you should switch this expression to use `mkDerivation` which will automatically add `wrapQtAppsHook`.
