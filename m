From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various small crossDrv fixes
Date: Thu, 13 Apr 2017 21:20:01 +0000
Message-ID: <24871.rc111489798@nixpkgs.nixlore.dev>
In-Reply-To: <24871.patch.f89504d06746@nixpkgs.nixlore.dev>
References: <24871@nixpkgs.nixlore.dev> <24871.patch.f89504d06746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24871#discussion_r111489798
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmod/default.nix b/pkgs/os-specific/linux/kmod/default.nix
> @@ -14,13 +14,17 @@ in stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ autoreconfHook pkgconfig libxslt ];
> -  buildInputs = [ xz /* zlib */ ];
> +  buildInputs = [ xz ];

Use `nativeBuildInputs = [ xz ]` and no `crossAttrs`.
