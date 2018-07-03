From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Write: init at 2.0.9 from Styluslabs
Date: Tue, 03 Jul 2018 02:34:08 +0000
Message-ID: <42574.rc199668856@nixpkgs.nixlore.dev>
In-Reply-To: <42574.patch.4d1818342147@nixpkgs.nixlore.dev>
References: <42574@nixpkgs.nixlore.dev> <42574.patch.4d1818342147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42574#discussion_r199668856
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/write_stylus/default.nix b/pkgs/applications/graphics/write_stylus/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "http://www.styluslabs.com/write/write${version}.tar.gz";
> +    sha256 = "1p6glp4vdpwl8hmhypayc4cvs3j9jfmjfhhrgqm2xkgl5bfbv2qd";
> +  };
> +  sourceRoot = ".";
> +
> +  buildPhase = ":";   # nothing to build

You can probably use `dontBuild = true;` here.
