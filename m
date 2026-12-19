From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonora: init at 0.55.0
Date: Sat, 19 Dec 2026 09:15:57 +0000
Message-ID: <603458.rc4987160239@nixpkgs.nixlore.dev>
In-Reply-To: <603458.patch.422bcaf1730a@nixpkgs.nixlore.dev>
References: <603458@nixpkgs.nixlore.dev> <603458.patch.422bcaf1730a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603458#discussion_r4987160239
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonora/package.nix b/pkgs/by-name/so/sonora/package.nix
> @@ -0,0 +1,217 @@
> [...]
> +    exec ${stdenv.cc.bintools.dynamicLinker} \
> +      --library-path ${
> +        lib.makeLibraryPath [
> +          stdenv.cc.cc.lib
> +          pipewire
> +          libpulseaudio
> +        ]
> +      } "$@"

Is there some advantage to this over the "normal" approach of `LD_LIBRARY_PATH`? I suppose it also works..
