From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Thu, 30 Aug 2018 07:05:33 +0000
Message-ID: <45682.rc213923082@nixpkgs.nixlore.dev>
In-Reply-To: <45682.patch.43110d8af50e@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev> <45682.patch.43110d8af50e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#discussion_r213923082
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

Can be `-Werror` disable all together? This is a maintenance nightmare when upgrading gcc.
