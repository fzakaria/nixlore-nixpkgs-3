From: "matthias-t" <matthias-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rethinkdb: 2.3.6 -> 2.4.0, fix
Date: Fri, 29 May 2020 10:10:17 +0000
Message-ID: <87828.rc432387828@nixpkgs.nixlore.dev>
In-Reply-To: <87828.patch.bc82c4a74d6d@nixpkgs.nixlore.dev>
References: <87828@nixpkgs.nixlore.dev> <87828.patch.bc82c4a74d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87828#discussion_r432387828
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/rethinkdb/default.nix b/pkgs/servers/nosql/rethinkdb/default.nix
> @@ -36,6 +31,8 @@ stdenv.mkDerivation rec {
>      "--lib-path=${jemalloc}/lib"
>    ];
>  
> +  makeFlags = [ "rethinkdb" ];

> Fix build by building only the database server. Other make targets fetch
dependencies at build time and this behaviour cannot be overriden.
Therefore, the clients and web interface are no longer built. See
rethinkdb/rethinkdb#6867.

Is this ok?
