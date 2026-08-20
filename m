From: "landure" <landure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] voxtype: add OSD frontends, fix PATH wrapping, enable upstream features
Date: Thu, 20 Aug 2026 06:40:31 +0000
Message-ID: <542882.rc3819203060@nixpkgs.nixlore.dev>
In-Reply-To: <542882@nixpkgs.nixlore.dev>
References: <542882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542882#discussion_r3819203060
X-GitHub-Login: landure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260820064031.f5ahANYN53nanOEzhxrmAhFWuW_2lazq8riOu9wlxqc@z>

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

`vulkan-loader` should only be used if `vulkanSupport` is `true`

```nix
 lib.makeLibraryPath ([ wayland ]  ++ lib.optional vulkanSupport vulkan-loader);
```

Thank you for your work.
