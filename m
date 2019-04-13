From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapid-photo-downloader: 0.9.13 -> 0.9.14
Date: Sat, 13 Apr 2019 20:53:14 +0000
Message-ID: <59347.rc275132066@nixpkgs.nixlore.dev>
In-Reply-To: <59347.rc275129273@nixpkgs.nixlore.dev>
References: <59347@nixpkgs.nixlore.dev> <59347.rc275129273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59347#discussion_r275132066
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rapid-photo-downloader/default.nix b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
> @@ -54,11 +61,14 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  ];
>  
>    makeWrapperArgs = [
>      "--set GI_TYPELIB_PATH \"$GI_TYPELIB_PATH\""
>      "--set PYTHONPATH \"$PYTHONPATH\""
> +    "--prefix PATH : ${stdenv.lib.makeBinPath [ exiftool ]}"
> +    "--prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ libmediainfo ]}"
> +    "--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : \"$GST_PLUGIN_SYSTEM_PATH_1_0\""

Without setting `GST_PLUGIN_SYSTEM_PATH_1_0`, gstreamer can't find its plugins, and thus fails to generate thumbnails for video files.

`--set` seems reasonable to me, but virtually every other occurrence of `GST_PLUGIN_SYSTEM_PATH` in nixpkgs, including `wrapGAppsHook`, uses `--prefix`. Out of more than two dozen occurrences, only one (beets) uses `--set`.
