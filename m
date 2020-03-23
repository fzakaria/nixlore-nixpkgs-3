From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Mon, 23 Mar 2020 19:53:30 +0000
Message-ID: <83021.rc396718345@nixpkgs.nixlore.dev>
In-Reply-To: <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r396718345
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcstar/default.nix b/pkgs/applications/misc/gcstar/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  installPhase = ''
> +    tar xvfz $src
> +    cd GCstar-v${version}/gcstar
> +
> +    sed -i 's|/usr/bin/perl|'"${perl}"'/bin/perl|g' bin/gcstar
> +    sed -i 's|/usr/bin/perl|'"${perl}"'/bin/perl|g' ./install
> +    sed -i 's|/bin/sh|'"${bash}"'/bin/bash|g' share/gcstar/helpers/xdg-open

use patchShebangs instead. For executables in `$out` it's automatic.
