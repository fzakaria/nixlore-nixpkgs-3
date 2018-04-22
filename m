From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zn_poly: init at 0.9
Date: Sun, 22 Apr 2018 18:05:44 +0000
Message-ID: <38805.rc183245635@nixpkgs.nixlore.dev>
In-Reply-To: <38805.rc182819376@nixpkgs.nixlore.dev>
References: <38805@nixpkgs.nixlore.dev> <38805.rc182819376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38805#discussion_r183245635
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/zn_poly/default.nix b/pkgs/development/libraries/science/math/zn_poly/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  # but not implemented here.
> +  # It seems buggy anyways (see homepage).
> +  buildFlags = "all libzn_poly.so";
> +
> +  installPhase = ''
> +    mkdir -p "$out/include/zn_poly"
> +    mkdir -p "$out/lib"
> +    ls

Yes, its necessary. For some reason the regular `make install` does not install some header files and the so file. I've added a comment explaining this (and removed the stray `ls`).
