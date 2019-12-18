From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse: Use wrapQtAppsHook
Date: Wed, 18 Dec 2019 06:42:27 +0000
Message-ID: <75405.rc359172927@nixpkgs.nixlore.dev>
In-Reply-To: <75405.patch.1bcb6fb02704@nixpkgs.nixlore.dev>
References: <75405@nixpkgs.nixlore.dev> <75405.patch.1bcb6fb02704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75405#discussion_r359172927
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/muse/default.nix b/pkgs/applications/audio/muse/default.nix
> @@ -65,15 +67,5 @@ stdenv.mkDerivation {
> [...]
> -  '';
> -
> -  installPhase = ''
> -    mkdir $out
> -    cd build
> -    make install
> -  '';
> +  enableParallelBuilding = true;

This is default with cmake.
