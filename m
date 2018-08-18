From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecos: init at 2.0.6
Date: Sat, 18 Aug 2018 16:11:55 +0000
Message-ID: <45292.rc211080020@nixpkgs.nixlore.dev>
In-Reply-To: <45292.rc211078987@nixpkgs.nixlore.dev>
References: <45292@nixpkgs.nixlore.dev> <45292.rc211078987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45292#discussion_r211080020
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/ecos/default.nix b/pkgs/development/libraries/science/math/ecos/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A lightweight conic solver for second-order cone programming";
> +    homepage = https://www.embotech.com/ECOS;
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.bhipple ];
> +  };

Added `platforms.all`; this is a simple C library with no dependencies, so I'd expect it to "just work" everywhere.  That said, I've only tested it on `x64_64-linux` (and OfBorg seems to have tested it successfully on `aarch64-linux`).
