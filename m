From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: use wrapQtAppsHook to fix execution
Date: Sat, 17 Aug 2019 20:50:39 +0000
Message-ID: <66796.rc314959226@nixpkgs.nixlore.dev>
In-Reply-To: <66796.patch.eb8e9736604f@nixpkgs.nixlore.dev>
References: <66796@nixpkgs.nixlore.dev> <66796.patch.eb8e9736604f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66796#discussion_r314959226
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
> @@ -77,9 +78,12 @@ in buildPythonPackage rec {
>  
>    doCheck = true;
>  
> -
>    enableParallelBuilding = true;
>  
> +  passthru = {
> +    inherit wrapQtAppsHook;

can't we just use `wrapQtAppsHook` directly in the `anki` derivation?
