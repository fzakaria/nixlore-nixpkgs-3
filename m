From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubiks: init at 20070917
Date: Fri, 20 Apr 2018 08:23:04 +0000
Message-ID: <38803.rc182978524@nixpkgs.nixlore.dev>
In-Reply-To: <38803.rc182825474@nixpkgs.nixlore.dev>
References: <38803@nixpkgs.nixlore.dev> <38803.rc182825474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38803#discussion_r182978524
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/rubiks/default.nix b/pkgs/development/libraries/science/math/rubiks/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "http://mirrors.mit.edu/sage/spkg/upstream/rubiks/rubiks-${version}.tar.bz2";
> +    sha256 = "0zdmkb0j1kyspdpsszzb2k3279xij79jkx0dxd9f3ix1yyyg3yfq";
> +  };
> +
> +  preConfigure = ''
> +    export INSTALL="${coreutils}/bin/install"

But is that better? It would clutter the attributes of the package and basically depend on a side-effect of how attributes are handled (and passed as environment variables) in nix, right?
