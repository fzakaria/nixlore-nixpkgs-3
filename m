From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sphinxsearch: Add support for MySQL & xmlpipe2
Date: Thu, 27 Feb 2020 14:07:27 +0000
Message-ID: <80727.rc385146785@nixpkgs.nixlore.dev>
In-Reply-To: <80727.rc385138273@nixpkgs.nixlore.dev>
References: <80727@nixpkgs.nixlore.dev> <80727.rc385138273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80727#discussion_r385146785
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

it'll actually find the lib without any parameter :) I changed it to just use `--without-mysql` if the feature's not enabled. The optionals reflect the default expected configuration in this way.
