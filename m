From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nginx: change log and cache directories
Date: Mon, 04 May 2020 09:55:03 +0000
Message-ID: <85862.rc419326937@nixpkgs.nixlore.dev>
In-Reply-To: <85862.patch.98e0cba4690d@nixpkgs.nixlore.dev>
References: <85862@nixpkgs.nixlore.dev> <85862.patch.98e0cba4690d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85862#discussion_r419326937
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/tengine/default.nix b/pkgs/servers/http/tengine/default.nix
> @@ -53,6 +59,14 @@ stdenv.mkDerivation rec {
> [...]
> +    "--http-log-path=/var/log/nginx/access.log"
> +    "--error-log-path=/var/log/nginx/error.log"
> +    "--pid-path=/var/log/nginx/nginx.pid"
> +    "--http-client-body-temp-path=/var/cache/nginx/client_body"
> +    "--http-proxy-temp-path=/var/cache/nginx/proxy"
> +    "--http-fastcgi-temp-path=/var/cache/nginx/fastcgi"
> +    "--http-uwsgi-temp-path=/var/cache/nginx/uwsgi"
> +    "--http-scgi-temp-path=/var/cache/nginx/scgi"

same as above.
