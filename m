From: "dirkx" <dirkx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 16:24:01 +0000
Message-ID: <75620.rc357926086@nixpkgs.nixlore.dev>
In-Reply-To: <75620.rc357893340@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.rc357893340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357926086
X-GitHub-Login: dirkx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_ca/default.nix b/pkgs/servers/http/apache-modules/mod_ca/default.nix
> @@ -0,0 +1,33 @@
> [...]
> + buildInputs = [ gnused coreutils pkgconfig apacheHttpd openssl openldap ];
> +
> + configurePlatforms = [];
> + configureFlags = [
> +       "--with-apxs=${apacheHttpd.dev}/bin/apxs"
> +	];
> +
> + installPhase = "make INCLUDEDIR=$out/include LIBEXECDIR=$out/libexec install";

Well - it gets messier even - as you also have the include part - and the need for APXS to build the libraries in a way that apache can dlopen load them (i.e. get flags like -fPIC not from CFLAGS but from the CFLAGS and other flags used at the time of the apache compile). 

So APXS, as it comes with apache, has its own hardcode include and libexec locations (it predates pkgconfig)  -- and the includes are needed across package boundaries (in this case - we need the apache include files and the mod_ca files. 

Se we use a bit of a trick here to bypass APXS by a modified Makefile.am. But do not try to second guess APXS (by using normal gcc/clang compiles with identical flags). So as thin as possible.
