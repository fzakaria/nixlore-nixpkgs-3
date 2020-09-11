From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: add support for version 3.0.0
Date: Fri, 11 Sep 2020 14:26:21 +0000
Message-ID: <84246.rc487081490@nixpkgs.nixlore.dev>
In-Reply-To: <84246.rc485736203@nixpkgs.nixlore.dev>
References: <84246@nixpkgs.nixlore.dev> <84246.rc485736203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84246#discussion_r487081490
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/couchdb/3.0.0.nix b/pkgs/servers/http/couchdb/3.0.0.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ erlang icu openssl spidermonkey (python3.withPackages(ps: with ps; [ requests ]))];
> +  patches = [ ];
> +  postPatch = ''
> +    substituteInPlace src/couch/rebar.config.script --replace '/usr/include/mozjs-68' "${spidermonkey.dev}/include/mozjs-68"
> +
> +    patch bin/rebar <<EOF

rebar2 is used at configure/build so fixup is too late, but I changed this to manually call patchShebang.
