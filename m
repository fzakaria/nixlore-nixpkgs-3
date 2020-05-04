From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nginx: change log and cache directories
Date: Mon, 04 May 2020 09:53:01 +0000
Message-ID: <85862.rc419325924@nixpkgs.nixlore.dev>
In-Reply-To: <85862.patch.a19800fb48b5@nixpkgs.nixlore.dev>
References: <85862@nixpkgs.nixlore.dev> <85862.patch.a19800fb48b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85862#discussion_r419325924
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -68,6 +68,14 @@ stdenv.mkDerivation {
> [...]
> +    "--http-log-path=/var/log/nginx/access.log"
> +    "--error-log-path=/var/log/nginx/error.log"
> +    "--pid-path=/var/log/nginx/nginx.pid"
> +    "--http-client-body-temp-path=/var/cache/nginx/client_body"
> +    "--http-proxy-temp-path=/var/cache/nginx/proxy"
> +    "--http-fastcgi-temp-path=/var/cache/nginx/fastcgi"
> +    "--http-uwsgi-temp-path=/var/cache/nginx/uwsgi"
> +    "--http-scgi-temp-path=/var/cache/nginx/scgi"

Aren't these three directives more for IPC with other processes, and probably should be moved to RuntimeDirectory? WDYT, @aanderse ?
