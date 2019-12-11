From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/gnome: update wrapper args example, remove proliferated uses
Date: Wed, 11 Dec 2019 06:47:41 +0000
Message-ID: <75465.rc356426490@nixpkgs.nixlore.dev>
In-Reply-To: <75465.patch.abe3475df8fd@nixpkgs.nixlore.dev>
References: <75465@nixpkgs.nixlore.dev> <75465.patch.abe3475df8fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75465#discussion_r356426490
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rapid-photo-downloader/default.nix b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
> @@ -67,14 +67,16 @@ mkDerivationWith python3Packages.buildPythonApplication rec {
> [...]
> -    "\${qtWrapperArgs[@]}"
> -  ];
> +  preFixup = ''
> +    makeWrapperArgs+=(
> +      "--set GI_TYPELIB_PATH \"$GI_TYPELIB_PATH\""
> +      "--set PYTHONPATH \"$PYTHONPATH\""
> +      "--prefix PATH : ${stdenv.lib.makeBinPath [ exiftool vmtouch ]}"
> +      "--prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ libmediainfo ]}"

```suggestion
      --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ libmediainfo ]}"
```
