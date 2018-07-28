From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblinear: init at 2.20
Date: Sat, 28 Jul 2018 17:28:12 +0000
Message-ID: <44178.rc205948852@nixpkgs.nixlore.dev>
In-Reply-To: <44178.patch.122bfcc7336d@nixpkgs.nixlore.dev>
References: <44178@nixpkgs.nixlore.dev> <44178.patch.122bfcc7336d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44178#discussion_r205948852
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liblinear/default.nix b/pkgs/development/libraries/liblinear/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    make
> +    make lib
> +  '';
> +
> +  installPhase = let
> +    libSuff = stdenv.hostPlatform.extensions.sharedLibrary;
> +  in ''
> +    mkdir -p $out/lib $out/bin $out/include;

Accidental copy and paste from the libsvm expression.
