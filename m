From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Sun, 04 Aug 2019 20:10:30 +0000
Message-ID: <65283.rc310401821@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc310395343@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc310395343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r310401821
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2goserver/default.nix b/pkgs/applications/networking/remote/x2goserver/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    substituteInPlace X2Go/Server/DB.pm \
> +      --replace '$x2go_lib_path/libx2go-server-db-sqlite3-wrapper' \
> +                '/run/wrappers/bin/x2gosqliteWrapper'
> +    substituteInPlace x2goserver/sbin/x2godbadmin --replace 'user="x2gouser"' 'user="x2go"'
> +    substituteInPlace X2Go/Server/DB/SQLite3.pm --replace "user='x2gouser'" "user='x2go'"
> +  '';
> +
> +  makeFlags = [ "PREFIX=/" "NXLIBDIR=${nx-libs}/lib/nx" "PERL=${perl}/bin/perl" "PERL_INSTALLDIRS=vendor" ];

It's done, at least most bundled binaries don't need an extra PERL5LIB. Unfortunately this app also bundles it's own perl module, so I had to extract that to an extra derivation, which I can put in the perl.withPackages to avoid circular dependencies.
But it looks a lot cleaner this way in any case.
