From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Thu, 30 Aug 2018 08:08:23 +0000
Message-ID: <45682.rc213938550@nixpkgs.nixlore.dev>
In-Reply-To: <45682.rc213923082@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev> <45682.rc213923082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#discussion_r213938550
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
> @@ -1,22 +1,36 @@
> [...]
>  
> -  buildInputs = [ cmake unzip ] ++ lib.optional stdenv.isDarwin boost;
> +  # TODO: Investigate whether git can be dropped: It's only used to apply patches
> +  nativeBuildInputs = [ cmake pkgconfig git ];
> +
> +  buildInputs = [ lcms2 tinyxml ] ++ optional stdenv.isDarwin boost;
> +
> +  CXXFLAGS = "-Wno-error=unused-function -Wno-error=deprecated-declarations";

They can set it explicit in CFLAGS when running their CI build: https://github.com/imageworks/OpenColorIO/blob/master/.travis.yml
Apart from that they should default to `-Wall`.
