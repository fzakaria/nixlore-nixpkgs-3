From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libva: 2.6.1 -> 2.7.1
Date: Sat, 25 Apr 2020 17:14:13 +0000
Message-ID: <85886.rc415103777@nixpkgs.nixlore.dev>
In-Reply-To: <85886.rc415089680@nixpkgs.nixlore.dev>
References: <85886@nixpkgs.nixlore.dev> <85886.rc415089680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85886#discussion_r415103777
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

I was mainly wondering if it should be in `buildInputs` as well if it's a build- and run-time dependency (just in case you happen to know). IIRC many Nixpkgs expressions add it ONLY to `nativeBuildInputs`, which I though was correct, but after reading the documentation that seems to be wrong.

But in practice it currently shouldn't matter anyway AFAIK (I didn't check the code).
