From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 2017-05-12 -> 2018-07-13
Date: Sun, 15 Jul 2018 22:07:51 +0000
Message-ID: <43490.rc202556112@nixpkgs.nixlore.dev>
In-Reply-To: <43490.patch.380d404f65ad@nixpkgs.nixlore.dev>
References: <43490@nixpkgs.nixlore.dev> <43490.patch.380d404f65ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43490#discussion_r202556112
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/arc/default.nix b/pkgs/misc/themes/arc/default.nix
> @@ -1,43 +1,55 @@
> [...]
> +    sha256 = "1kkfnkiih0i3pds5mgd1v9lrdrp4nh4hk42mw7sa4fpbjff4jh6j";
>    };
>  
> -  nativeBuildInputs = [ autoreconfHook pkgconfig ];
> -  buildInputs = [ gnome3.gtk ];
> +  preBuild = ''
> +    # Shut up inkscape's warnings
> +    export HOME="$NIX_BUILD_ROOT"

What warning?
