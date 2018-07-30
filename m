From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql17: init at 17.2.0.1
Date: Mon, 30 Jul 2018 12:54:24 +0000
Message-ID: <44140.rc206121511@nixpkgs.nixlore.dev>
In-Reply-To: <44140.rc206120161@nixpkgs.nixlore.dev>
References: <44140@nixpkgs.nixlore.dev> <44140.rc206120161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44140#discussion_r206121511
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -119,4 +119,46 @@
> [...]
> +    installPhase = ''
> +      mkdir -p $out
> +      mkdir -p $out/libshim
> +      ln -s ${lib.makeLibraryPath [openssl]}/libssl.so.1.0.0 $out/libshim/libssl.so.1.0.2
> +      ln -s ${lib.makeLibraryPath [openssl]}/libcrypto.so.1.0.0 $out/libshim/libcrypto.so.1.0.2
> +      cp -r opt/microsoft/msodbcsql${versionMajor}/lib64 opt/microsoft/msodbcsql${versionMajor}/share $out/
> +      patchelf --set-rpath ${lib.makeLibraryPath [ openssl unixODBC kerberos curl libuuid stdenv.cc.cc]}:$out/libshim \
> +        $out/lib64/libmsodbcsql-${versionMajor}.${versionMinor}.so.${versionAdditional}

The `openssl` symlink could be added to `$out/lib` so it will be found by the hook.
