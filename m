From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv: fix drm and vulkan support
Date: Mon, 08 Jul 2019 23:39:32 +0000
Message-ID: <64442.rc301343267@nixpkgs.nixlore.dev>
In-Reply-To: <64442.patch.0023984140e6@nixpkgs.nixlore.dev>
References: <64442@nixpkgs.nixlore.dev> <64442.patch.0023984140e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64442#discussion_r301343267
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libplacebo/default.nix b/pkgs/development/libraries/libplacebo/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  nativeBuildInputs = [ meson ninja pkgconfig ];
> +  buildInputs = [ vulkan-headers vulkan-loader shaderc glslang lcms2 ];
> +
> +  mesonFlags = [ "-Dauto_features=enabled" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Reusable library for GPU-accelerated video/image rendering primitives";
> +    license = licences.lgpl21Plus;

```suggestion
    homepage = "https://code.videolan.org/videolan/libplacebo";
    license = licences.lgpl21Plus;
```
