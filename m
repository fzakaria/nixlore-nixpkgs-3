From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_gpu: init at 20190124
Date: Mon, 01 Jul 2019 17:35:25 +0000
Message-ID: <63608.rc299147415@nixpkgs.nixlore.dev>
In-Reply-To: <63608.patch.e72a02e68ce8@nixpkgs.nixlore.dev>
References: <63608@nixpkgs.nixlore.dev> <63608.patch.e72a02e68ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63608#discussion_r299147415
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL_gpu/default.nix b/pkgs/development/libraries/SDL_gpu/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  patchPhase = ''
> +    sed -ie '210s#''${OUTPUT_DIR}/lib#''${CMAKE_INSTALL_LIBDIR}#' src/CMakeLists.txt
> +    sed -ie '213s#''${OUTPUT_DIR}/lib#''${CMAKE_INSTALL_LIBDIR}#' src/CMakeLists.txt
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A library for high-performance, modern 2D graphics with SDL written in C.";

Please omit trailing period as described in the nixpkgs manual.
