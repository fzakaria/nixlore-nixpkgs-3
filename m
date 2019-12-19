From: "gustavderdrache" <gustavderdrache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oniguruma: set CMake flags for static builds
Date: Thu, 19 Dec 2019 15:50:22 +0000
Message-ID: <75950.rc359931026@nixpkgs.nixlore.dev>
In-Reply-To: <75950.rc359923980@nixpkgs.nixlore.dev>
References: <75950@nixpkgs.nixlore.dev> <75950.rc359923980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75950#discussion_r359931026
X-GitHub-Login: gustavderdrache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -243,4 +243,6 @@ in {
>    ) super.ocaml-ng;
>    
>    python27 = super.python27.override { static = true; };
> +
> +  oniguruma = super.oniguruma.overrideAttrs (_: { cmakeFlags = ["-DBUILD_SHARED_LIBS=OFF"]; });

Oops, I thought this was the convention. What's a good model for me to refer to?
