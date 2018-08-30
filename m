From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Thu, 30 Aug 2018 18:09:53 +0000
Message-ID: <45682.rc214129406@nixpkgs.nixlore.dev>
In-Reply-To: <45682.rc213923082@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev> <45682.rc213923082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#discussion_r214129406
X-GitHub-Login: Thra11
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

I've replaced the CXX_FLAGS expression which disabled errors on unused-function and deprecated-declarations with a postPatch that strips both occurences of -Werror.
