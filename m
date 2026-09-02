From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] voxtype: add OSD frontends, fix PATH wrapping, enable upstream features
Date: Wed, 02 Sep 2026 06:40:14 +0000
Message-ID: <542882.rc3911419201@nixpkgs.nixlore.dev>
In-Reply-To: <542882.rc3819203060@nixpkgs.nixlore.dev>
References: <542882@nixpkgs.nixlore.dev> <542882.rc3819203060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542882#discussion_r3911419201
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260902064014.rElH0w9qfcojU3yuYsNzSgqvxTLC6qli-Lzsuu3D5L0@z>

> diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
> @@ -162,6 +175,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
>          --prefix LD_LIBRARY_PATH : "${lib.getLib onnxruntime}/lib"
>        ''}
>    ''
> +  + lib.optionalString osdNativeSupport ''
> +    wrapProgram $out/bin/voxtype-osd-native \
> +      --prefix LD_LIBRARY_PATH : "${
> +        lib.makeLibraryPath [
> +          vulkan-loader

Indeed.
