From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] syncthing: Add discovery/relay servers, improve build
Date: Thu, 15 Feb 2018 06:21:02 +0000
Message-ID: <34831.rc168388052@nixpkgs.nixlore.dev>
In-Reply-To: <34831.patch.7eaf44ecd90d@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev> <34831.patch.7eaf44ecd90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831#discussion_r168388052
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -1,57 +1,99 @@
> [...]
> -    owner  = "syncthing";
> -    repo   = "syncthing";
> -    rev    = "v${version}";
> -    sha256 = "1gdkx6lbzmdz2hqc9slbq41rwgkxmdisnj0iywx4mppmc2b4v6wh";
> -  };
> +    stdenv.mkDerivation rec {
> +      version = "0.14.44";
> +      name = "${args.name}-${version}";

You can just use ```name``` instead of ```args.name```.
