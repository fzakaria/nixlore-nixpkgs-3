From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmsx: init at git-2017-11-02
Date: Thu, 09 Nov 2017 14:58:58 +0000
Message-ID: <31184.rc149984599@nixpkgs.nixlore.dev>
In-Reply-To: <31184.patch.9e7b91685230@nixpkgs.nixlore.dev>
References: <31184@nixpkgs.nixlore.dev> <31184.patch.9e7b91685230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31184#discussion_r149984599
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/openmsx/default.nix b/pkgs/misc/emulators/openmsx/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildInputs = [ alsaLib glew mesa_noglu libpng
> +    libogg libtheora libvorbis freetype
> +    SDL SDL_image SDL_ttf tcl zlib ];
> +
> +  customBuildFile = ./custom-nixos.mk;
> +
> +  postUnpack = ''
> +    cp ${customBuildFile} $sourceRoot/build/custom.mk

Semantically this fits better in `postPatch`, additionally making `$sourceRoot` unnecessary.  Also `customBuildFile` can be inlined:

```
postPatch = ''
  cp ${./custom-nixos.mk} build/custom.mk
'';
```
