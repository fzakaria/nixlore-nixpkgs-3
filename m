From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrb-338: init at 2026.1230.1552
Date: Tue, 08 Dec 2026 20:13:10 +0000
Message-ID: <593842.rc4847053962@nixpkgs.nixlore.dev>
In-Reply-To: <593842.rc4832936387@nixpkgs.nixlore.dev>
References: <593842@nixpkgs.nixlore.dev> <593842.rc4832936387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593842#discussion_r4847053962
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208201310.-hYRqJ9hno3VEVio8uZaXVOrHusXn4PhGK1MCkC9a1M@z>

> diff --git a/pkgs/by-name/op/openrb-338/package.nix b/pkgs/by-name/op/openrb-338/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +        libxkbcommon
> +        libGL
> +        wayland
> +        vulkan-loader
> +        dbus
> +      ]
> +    }" $out/bin/OpenRB-338
> +  '';

yes, without it I get at runtime:

```
OpenRB-338 could not open its window: winit EventLoopError: os error at /build/openrb-338-2026.1204.1105-vendor/source-registry-0/winit-0.30.13/src/platform_impl/linux/wayland/event_loop/mod.rs:89: The wayland library could not be loaded
```

I've cleaned it up a bit and used --add-rpath instead of --set-rpath.
