From: "f--t" <f--t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 20180627-beta -> 20190129-beta
Date: Sun, 20 Oct 2019 18:48:16 +0000
Message-ID: <70973.rc336791314@nixpkgs.nixlore.dev>
In-Reply-To: <70973.patch.f50fca7dc72f@nixpkgs.nixlore.dev>
References: <70973@nixpkgs.nixlore.dev> <70973.patch.f50fca7dc72f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70973#discussion_r336791314
X-GitHub-Login: f--t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meshlab/default.nix b/pkgs/applications/graphics/meshlab/default.nix
> @@ -32,21 +40,47 @@ in stdenv.mkDerivation {
> [...]
>  
> -  buildPhase = ''
> -    # MeshLab has ../vcglib hardcoded everywhere, so move the source dir
> -    mv ../vcglib-${vcglibRev} ../vcglib
> +      # Make all source files writable so that patches can be applied.
> +      chmod -R u+w ..
> +    ''
> +    # Unfixed upstream compile error; see

thanks for including the explanations for each patch
