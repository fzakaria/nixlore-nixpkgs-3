From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] getdns: init -> 1.3.0
Date: Tue, 13 Feb 2018 08:46:52 +0000
Message-ID: <34910.rc167793152@nixpkgs.nixlore.dev>
In-Reply-To: <34910@nixpkgs.nixlore.dev>
References: <34910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34910#discussion_r167793152
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/getdns/default.nix b/pkgs/development/libraries/getdns/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  patchPhase = ''substituteInPlace m4/acx_openssl.m4 \
> +    --replace /usr/local/ssl ${openssl.dev}
> +    '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A modern asynchronous DNS API";
> +    longDescription = ''
> +getdns is an implementation of a modern asynchronous DNS API; the

You can safely indent the description inside `''` quote.
