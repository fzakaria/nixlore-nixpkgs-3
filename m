From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapid-photo-downloader: 0.9.13 -> 0.9.14
Date: Sat, 13 Apr 2019 19:19:07 +0000
Message-ID: <59347.rc275129270@nixpkgs.nixlore.dev>
In-Reply-To: <59347.patch.92c331f78e7e@nixpkgs.nixlore.dev>
References: <59347@nixpkgs.nixlore.dev> <59347.patch.92c331f78e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59347#discussion_r275129270
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rapid-photo-downloader/default.nix b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
> @@ -19,24 +19,31 @@ python3Packages.buildPythonApplication rec {
> [...]
> -      --replace "import problemnotification" "import raphodo.problemnotification"
>    '';
>  
> -  nativeBuildInputs = [ file intltool gobject-introspection ];
> +  nativeBuildInputs = [
> +    exiftool
> +    file
> +    intltool

Why was `gobject-introspection` removed? And why is `exiftool` there? Maybe the three packages listed are actually `checkInputs`?
