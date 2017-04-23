From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quakespasm: init at 0.92.1
Date: Sun, 23 Apr 2017 22:42:33 +0000
Message-ID: <25160.rc112846627@nixpkgs.nixlore.dev>
In-Reply-To: <25160.patch.bbf114cf228b@nixpkgs.nixlore.dev>
References: <25160@nixpkgs.nixlore.dev> <25160.patch.bbf114cf228b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25160#discussion_r112846627
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/default.nix b/pkgs/games/quakespasm/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  preInstall = ''
> +    mkdir -p "$out/bin"
> +    substituteInPlace Makefile --replace "/usr/local/games" "$out/bin"
> +  '';
> +  
> +  enableParallelBuilding = true;
> +  
> +  platforms = ["x86_64-linux"];

this should be moved to `meta`. also, you probably want to use `stdenv.lib.platforms.linux` instead of hardcoding `x86_64-linux`, to allow the package to be built on 32 bit as well.
