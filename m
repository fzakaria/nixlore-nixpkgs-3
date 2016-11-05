From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeimage: darwin compatibility
Date: Sat, 05 Nov 2016 09:50:55 +0000
Message-ID: <20114.rc86661632@nixpkgs.nixlore.dev>
In-Reply-To: <20114.patch.7850a6b0ecc6@nixpkgs.nixlore.dev>
References: <20114@nixpkgs.nixlore.dev> <20114.patch.7850a6b0ecc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20114#discussion_r86661632
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -1,31 +1,48 @@
> [...]
>    src = fetchurl {
>      url = mirror://sourceforge/freeimage/FreeImage3170.zip;
>      sha256 = "12bz57asdcfsz3zr9i9nska0fb6h3z2aizy412qjqkixkginbz7v";
>    };
> -  buildInputs = [ unzip ];
> -  prePatch = ''
> -      sed -e s@/usr/@$out/@ \
> +  buildInputs = [ unzip ] ++ stdenv.lib.optional stdenv.isDarwin darwin.cctools;

I prefer to inherit `darwin` attributes into the callPackage scope
