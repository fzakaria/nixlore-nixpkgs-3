From: "nolight132" <nolight132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonora: init at 0.55.0
Date: Sat, 19 Dec 2026 15:14:57 +0000
Message-ID: <603458.rc4988504705@nixpkgs.nixlore.dev>
In-Reply-To: <603458.rc4987160239@nixpkgs.nixlore.dev>
References: <603458@nixpkgs.nixlore.dev> <603458.rc4987160239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603458#discussion_r4988504705
X-GitHub-Login: nolight132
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

We could use the variable, but `dynamicLinker` would still be needed due to the binary being downloaded at runtime unpatched - it wouldn't find Nix's `ld.so`.
