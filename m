From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: 1.0.6 -> 1.0.8
Date: Thu, 18 Jul 2019 22:29:15 +0000
Message-ID: <65029.rc305140060@nixpkgs.nixlore.dev>
In-Reply-To: <65029.patch.43d82e9a2b91@nixpkgs.nixlore.dev>
References: <65029@nixpkgs.nixlore.dev> <65029.patch.43d82e9a2b91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65029#discussion_r305140060
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
> @@ -1,38 +1,28 @@
> [...]
> -  configureFlags =
> -    stdenv.lib.optionals linkStatic [ "--enable-static" "--disable-shared" ];
> +  postInstall = ''
> +    moveToOutput bin $bin
> +    ln -s libbz2.so.1.0 libbz2.so.1
> +    ln -s libbz2.so.1   libbz2.so
> +    mv libbz2.so* $out/lib
> +    rm $out/lib/libbz2.a

I'm assuming some people would like to statically link to libz2.a.

A solution i like is what zlib does https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/zlib/default.nix which is conditionally create another output "static" contains the .a under "lib/libz.a"
