From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Update EDA tools
Date: Sun, 09 Feb 2020 04:57:08 +0000
Message-ID: <79572.rc376755133@nixpkgs.nixlore.dev>
In-Reply-To: <79572.patch.9daef31b0ce2@nixpkgs.nixlore.dev>
References: <79572@nixpkgs.nixlore.dev> <79572.patch.9daef31b0ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79572#discussion_r376755133
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nextpnr/default.nix b/pkgs/development/compilers/nextpnr/default.nix
> @@ -58,12 +59,7 @@ with stdenv; mkDerivation rec {
> [...]
>          "-DOPENGL_INCLUDE_DIR=${OpenGL}/Library/Frameworks");
>  
> -  # Fix the version number. This is a bit stupid (and fragile) in practice
> -  # but works ok. We should probably make this overrideable upstream.
>    patchPhase = with builtins; ''
> -    substituteInPlace ./CMakeLists.txt \
> -      --replace 'git log -1 --format=%h' 'echo ${substring 0 11 (elemAt srcs 0).rev}'
> -

❤️
