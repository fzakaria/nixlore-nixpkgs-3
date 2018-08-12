From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darktable: Fix compilation on macOS
Date: Sun, 12 Aug 2018 10:28:20 +0000
Message-ID: <44922.rc209450343@nixpkgs.nixlore.dev>
In-Reply-To: <44922.patch.61cbf57300c9@nixpkgs.nixlore.dev>
References: <44922@nixpkgs.nixlore.dev> <44922.patch.61cbf57300c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44922#discussion_r209450343
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/darktable/default.nix b/pkgs/applications/graphics/darktable/default.nix
> @@ -18,32 +18,42 @@ stdenv.mkDerivation rec {
> [...]
>    cmakeFlags = [
>      "-DBUILD_USERMANUAL=False"
> +  ] ++ stdenv.lib.optionals stdenv.isDarwin [
> +    "-DUSE_COLORD=OFF"
> +    "-DUSE_KWALLET=OFF"
>    ];
>  
> +  ldLibraryPathPrefix = "$out/lib/darktable" + stdenv.lib.optionalString stdenv.isLinux ":${ocl-icd}/lib";

I would move this into a let statement.
