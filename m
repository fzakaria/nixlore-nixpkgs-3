From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: add support for version 2.0.0
Date: Thu, 16 Mar 2017 21:03:08 +0000
Message-ID: <22897.rc106530710@nixpkgs.nixlore.dev>
In-Reply-To: <22897.rc106019996@nixpkgs.nixlore.dev>
References: <22897@nixpkgs.nixlore.dev> <22897.rc106019996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22897#discussion_r106530710
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/couchdb/2.0.0.nix b/pkgs/servers/http/couchdb/2.0.0.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  buildInputs = [ erlang icu openssl spidermonkey makeWrapper ];
> +
> +  patches = [ ./jsapi.patch ];
> +  postPatch = ''
> +    substituteInPlace src/couch/rebar.config.script --replace '-DHAVE_CURL -I/usr/local/include' "-DHAVE_CURL -I/usr/local/include $NIX_CFLAGS_COMPILE"
> +
> +    patch bin/rebar <<EOF

Ok. I'm pretty sure I asked that before 😄 .
