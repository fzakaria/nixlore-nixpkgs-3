From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad-unstable-small: init to build kicad-unstable's base on hydra
Date: Tue, 12 May 2020 06:36:23 +0000
Message-ID: <82634.rc423493607@nixpkgs.nixlore.dev>
In-Reply-To: <82634.rc423262409@nixpkgs.nixlore.dev>
References: <82634@nixpkgs.nixlore.dev> <82634.rc423262409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82634#discussion_r423493607
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -56,9 +56,11 @@ stdenv.mkDerivation rec {
> [...]
>    # kicad nightlies use git describe --dirty
>    # nix removes .git, so its approximated here
> +  # "-1" appended to indicate we're adding a patch
>    postPatch = ''
>      substituteInPlace CMakeModules/KiCadVersion.cmake \
> -      --replace "unknown" ${builtins.substring 0 10 src.rev}
> +      --replace "unknown" "${builtins.substring 0 10 src.rev}-1" \
> +      --replace "${version}" "${version}-1"

my goal with this was to make it clear in a kicad bug report (which contains that string) which commit the package was based on, while still making it clear a patch was added
