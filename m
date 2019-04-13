From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapid-photo-downloader: 0.9.13 -> 0.9.14
Date: Sat, 13 Apr 2019 20:42:53 +0000
Message-ID: <59347.rc275131817@nixpkgs.nixlore.dev>
In-Reply-To: <59347.rc275129270@nixpkgs.nixlore.dev>
References: <59347@nixpkgs.nixlore.dev> <59347.rc275129270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59347#discussion_r275131817
X-GitHub-Login: callahad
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

As for `gobject-introspection`, I honestly don't understand why, but the build only succeeds if it's in in `buildInputs`. Whether or not it's in `nativeBuildInputs` doesn't seem to matter.
