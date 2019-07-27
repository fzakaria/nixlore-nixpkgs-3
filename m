From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Sat, 27 Jul 2019 23:43:31 +0000
Message-ID: <65283.rc307980698@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc307961799@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc307961799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r307980698
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2goserver/default.nix b/pkgs/applications/networking/remote/x2goserver/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +        --set PERL5LIB "${with perlPackages; makePerlPath
> +          [ DBI DBDSQLite FileBaseDir TryTiny CaptureTiny ConfigSimple Switch ]}:$out"
> +    done
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {

I added myself.
