From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libva: 2.6.1 -> 2.7.1
Date: Sat, 25 Apr 2020 15:56:23 +0000
Message-ID: <85886.rc415089680@nixpkgs.nixlore.dev>
In-Reply-To: <85886.patch.74ac6ffad033@nixpkgs.nixlore.dev>
References: <85886@nixpkgs.nixlore.dev> <85886.patch.74ac6ffad033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85886#discussion_r415089680
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
> @@ -7,22 +7,22 @@
> [...]
>  
>    outputs = [ "dev" "out" ];
>  
>    nativeBuildInputs = [ autoreconfHook pkgconfig wayland ];
>  
>    buildInputs = [ libdrm ]
> -    ++ lib.optionals (!minimal) [ libva-minimal libX11 libXext libXfixes wayland libffi libGL ];
> +    ++ lib.optionals (!minimal) [ libva-minimal libX11 libXext libXfixes libffi libGL ];

I see this does depend on wayland optionally https://github.com/intel/libva/blob/master/meson.build#L99, and I don't think we should change this?
