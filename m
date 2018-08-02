From: "spencerjanssen" <spencerjanssen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql17: init at 17.2.0.1
Date: Thu, 02 Aug 2018 02:43:21 +0000
Message-ID: <44140.rc207087462@nixpkgs.nixlore.dev>
In-Reply-To: <44140.rc207084735@nixpkgs.nixlore.dev>
References: <44140@nixpkgs.nixlore.dev> <44140.rc207084735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44140#discussion_r207087462
X-GitHub-Login: spencerjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -119,4 +119,45 @@
> [...]
> +
> +    unpackPhase = "dpkg -x $src ./";
> +    buildPhase = "";
> +
> +    installPhase = ''
> +      mkdir -p $out
> +      mkdir -p $out/lib
> +      ln -s ${lib.makeLibraryPath [openssl]}/libssl.so.1.0.0 $out/lib/libssl.so.1.0.2

Thanks.  That makes sense.
