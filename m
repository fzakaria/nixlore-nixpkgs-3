From: "fsimonis" <fsimonis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] precice: fix output and cmake
Date: Tue, 07 Jan 2020 09:13:03 +0000
Message-ID: <76937.rc363652611@nixpkgs.nixlore.dev>
In-Reply-To: <76937.rc363438675@nixpkgs.nixlore.dev>
References: <76937@nixpkgs.nixlore.dev> <76937.rc363438675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76937#discussion_r363652611
X-GitHub-Login: fsimonis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/precice/default.nix b/pkgs/development/libraries/precice/default.nix
> @@ -12,14 +12,21 @@ stdenv.mkDerivation rec {
> [...]
> +                -DPETSC=off
> +                -DCMAKE_BUILD_TYPE=Debug
> +                -DCMAKE_INSTALL_PREFIX=$out
> +                "
>    '';
> -
>    nativeBuildInputs = [ cmake gcc ];
>    buildInputs = [ boost eigen libxml2 openmpi python2 python2Packages.numpy ];

Hi there, it is now https://github.com/precice/precice/pull/481/
