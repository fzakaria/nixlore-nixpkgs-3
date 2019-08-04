From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Sun, 04 Aug 2019 16:57:47 +0000
Message-ID: <65283.rc310395343@nixpkgs.nixlore.dev>
In-Reply-To: <65283.patch.1eb8f58130ff@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.patch.1eb8f58130ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r310395343
X-GitHub-Login: aanderse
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

See comment about about potentially replacing the `PERL` binary here with `perl.withPackages` and then not having to deal with any `-I` or `PERL5LIB` mess.
