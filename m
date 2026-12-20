From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedv: wrap binary to include numpy in PYTHONPATH
Date: Sun, 20 Dec 2026 20:07:55 +0000
Message-ID: <603107.rc4994775523@nixpkgs.nixlore.dev>
In-Reply-To: <603107.patch.71bddf530b04@nixpkgs.nixlore.dev>
References: <603107@nixpkgs.nixlore.dev> <603107.patch.71bddf530b04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603107#discussion_r4994775523
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedv/package.nix b/pkgs/by-name/fr/freedv/package.nix
> @@ -189,15 +193,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      mv $out/bin/FreeDV.app $out/Applications
> -      makeWrapper $out/Applications/FreeDV.app/Contents/MacOS/FreeDV $out/bin/freedv
> -    '';
> +  postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
> +    install -Dm755 _deps/freedv_backend-build/rade_build/src/librade.* -t $out/lib
> +    wrapProgram $out/bin/freedv \
> +      --prefix PYTHONPATH : "${python3Packages.numpy}/${python3.sitePackages}"
> +  '';

Looks like some Darwin bundling logic has been removed?
