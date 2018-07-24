From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps: enable systemd support when available
Date: Tue, 24 Jul 2018 00:59:29 +0000
Message-ID: <43817.rc204596667@nixpkgs.nixlore.dev>
In-Reply-To: <43817.patch.86b097432aef@nixpkgs.nixlore.dev>
References: <43817@nixpkgs.nixlore.dev> <43817.patch.86b097432aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43817#discussion_r204596667
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
> @@ -11,14 +22,16 @@ stdenv.mkDerivation rec {
>    };
>  
>    buildInputs = [ ncurses ];
> -  nativeBuildInputs = [ pkgconfig ];
> +  nativeBuildInputs = [ pkgconfig ]
> +    ++ lib.optional withSystemd systemd;

This should be a build input.
