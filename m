From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: add support for version 2.0.0
Date: Thu, 23 Feb 2017 13:12:41 +0000
Message-ID: <22897.rc102708729@nixpkgs.nixlore.dev>
In-Reply-To: <22897.rc101831963@nixpkgs.nixlore.dev>
References: <22897@nixpkgs.nixlore.dev> <22897.rc101831963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22897#discussion_r102708729
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/couchdb/2.0.0.nix b/pkgs/servers/http/couchdb/2.0.0.nix
> @@ -0,0 +1,56 @@
> [...]
> +    patch src/couch/rebar.config.script <<EOF
> +    74c74
> +    <                 {"-DHAVE_CURL -I/usr/local/include", "-DHAVE_CURL -lmozjs185 -lcurl"};
> +    ---
> +    >                 {"-DHAVE_CURL -I/usr/local/include ''$NIX_CFLAGS_COMPILE", "-DHAVE_CURL -lmozjs185 -lcurl"};
> +    EOF
> +
> +    patch bin/rebar <<EOF

used substituteInPlace for the CFLAGs in the rebar script
