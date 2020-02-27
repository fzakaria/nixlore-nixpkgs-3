From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sphinxsearch: Add support for MySQL & xmlpipe2
Date: Thu, 27 Feb 2020 14:56:52 +0000
Message-ID: <80727.rc385167669@nixpkgs.nixlore.dev>
In-Reply-To: <80727.rc385138273@nixpkgs.nixlore.dev>
References: <80727@nixpkgs.nixlore.dev> <80727.rc385138273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80727#discussion_r385167669
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/sphinxsearch/default.nix b/pkgs/servers/search/sphinxsearch/default.nix
> @@ -1,31 +1,44 @@
> [...]
> +  enableParallelBuilding = true;
>  
>    configureFlags = [
>      "--program-prefix=sphinxsearch-"
> -    "--without-mysql"
>      "--enable-id64"
> +  ] ++ (if enableMysql then [
> +    "--with-mysql=${libmysqlclient}/"

Yup, that's likely it. That also explains why you needed the explicit dependencies on openssl and zlib, which are propagated by libmysqlclient. Fairly sure depending on the client lib instead of a whole database server is the way to go here, though ;)
