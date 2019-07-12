From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv: fix drm and vulkan support
Date: Fri, 12 Jul 2019 06:38:36 +0000
Message-ID: <64442.rc302845612@nixpkgs.nixlore.dev>
In-Reply-To: <64442.patch.0023984140e6@nixpkgs.nixlore.dev>
References: <64442@nixpkgs.nixlore.dev> <64442.patch.0023984140e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64442#discussion_r302845612
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libplacebo/default.nix b/pkgs/development/libraries/libplacebo/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0ib12i2491piwiz0g5n5izr5jmn5fhwzicq97vfki3r7wrdb54mz";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkgconfig ];
> +  buildInputs = [ vulkan-headers vulkan-loader shaderc glslang lcms2 ];
> +
> +  mesonFlags = [ "-Dauto_features=enabled" ];

staging-next was merged so this should be default now
```suggestion
```

will need a rebase
