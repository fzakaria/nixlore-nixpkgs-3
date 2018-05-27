From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamcmd: init at 20180104
Date: Sun, 27 May 2018 21:42:35 +0000
Message-ID: <38878.rc191088750@nixpkgs.nixlore.dev>
In-Reply-To: <38878.rc183223235@nixpkgs.nixlore.dev>
References: <38878@nixpkgs.nixlore.dev> <38878.rc183223235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38878#discussion_r191088750
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/steamcmd.nix b/pkgs/games/steam/steamcmd.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "20180104"; # According to steamcmd_linux.tar.gz mtime
> +
> +  src = fetchurl {
> +    url = https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz;
> +    sha256 = "0z0y0zqvhydmfc9y9vg5am0vz7m3gbj4l2dwlrfz936hpx301gyf";
> +  };
> +
> +  unpackCmd = ''

The source tarball does not have a top-level directory. I found a `preUnpack` incantation that works from another package, so hopefully it's a bit cleaner.
