From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamcmd: init at 20180104
Date: Sun, 22 Apr 2018 01:28:51 +0000
Message-ID: <38878.rc183223235@nixpkgs.nixlore.dev>
In-Reply-To: <38878.patch.0b2b7b2d537d@nixpkgs.nixlore.dev>
References: <38878@nixpkgs.nixlore.dev> <38878.patch.0b2b7b2d537d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38878#discussion_r183223235
X-GitHub-Login: matthewbauer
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

I think the default unpack should work. Any reason for including this?
