From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: add support for version 2.0.0
Date: Wed, 15 Mar 2017 11:47:23 +0000
Message-ID: <22897.rc106145351@nixpkgs.nixlore.dev>
In-Reply-To: <22897.rc106019996@nixpkgs.nixlore.dev>
References: <22897@nixpkgs.nixlore.dev> <22897.rc106019996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22897#discussion_r106145351
X-GitHub-Login: timor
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

It does not work.  "bin/rebar" is basically a bytecode archive  file with a shebang in front to call the interpreter.  For some reason that I could not debug, using substituteInPlace does not work in the same way as using patch, and causes the resulting file to be not executable correctly.  For that reason, I kept it that way.
