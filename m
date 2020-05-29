From: "matthias-t" <matthias-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rethinkdb: 2.3.6 -> 2.4.0, fix
Date: Fri, 29 May 2020 09:21:06 +0000
Message-ID: <87828.rc432362067@nixpkgs.nixlore.dev>
In-Reply-To: <87828.rc432228666@nixpkgs.nixlore.dev>
References: <87828@nixpkgs.nixlore.dev> <87828.rc432228666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87828#discussion_r432362067
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/rethinkdb/default.nix b/pkgs/servers/nosql/rethinkdb/default.nix
> @@ -5,19 +5,14 @@
> [...]
>  
> -  patches = [
> -    (fetchurl {
> -        url = "https://github.com/rethinkdb/rethinkdb/commit/871bd3705a1f29c4ab07a096d562a4b06231a97c.patch";
> -        sha256 = "05nagixlwnq3x7441fhll5vs70pxppbsciw8qjqp660bdb5m4jm1";
> -    })
> -  ];
> +  patches = [ ./v8-no-snapshot.patch ];

Will that suffice? I'm not certain how exactly RethinkDB uses V8 or why the snapshots segfault. When I removed the failing patch, which originally disabled V8 snapshots, I noticed that making V8 snapshots would still segfault the build, so I adapted it for the most recent version of RethinkDB, upon which the build succeeded. But I'm unsure I understand what's going on. The commit message of the original patch is "Workaround for building V8 with GCC 6.2".
