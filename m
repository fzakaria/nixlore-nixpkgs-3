From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libva: 2.6.1 -> 2.7.1
Date: Sat, 25 Apr 2020 16:30:28 +0000
Message-ID: <85886.rc415095751@nixpkgs.nixlore.dev>
In-Reply-To: <85886.rc415089680@nixpkgs.nixlore.dev>
References: <85886@nixpkgs.nixlore.dev> <85886.rc415089680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85886#discussion_r415095751
X-GitHub-Login: primeos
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

Yes, we should definitely keep Wayland support. I only removed it because it's already in `nativeBuildInputs` (for `wayland-scanner`). IIRC most packages don't put dependencies in both `nativeBuildInputs` and `buildInputs` if they're needed at build- and run-time, but after quickly looking over the [documentation](https://nixos.org/nixpkgs/manual/#ssec-stdenv-dependencies) this should probably be the case: "But since these packages are only guaranteed to be able to run then, they shouldn't persist as run-time dependencies. This isn't currently enforced, but could be in the future."

Do you know more about this?
Anyway, I reverted the change to avoid potential problems ;)
