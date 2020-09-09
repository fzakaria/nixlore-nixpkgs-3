From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: add support for version 3.0.0
Date: Wed, 09 Sep 2020 16:23:28 +0000
Message-ID: <84246.rc485746992@nixpkgs.nixlore.dev>
In-Reply-To: <84246.r485178853@nixpkgs.nixlore.dev>
References: <84246@nixpkgs.nixlore.dev> <84246.r485178853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84246#discussion_r485746992
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/couchdb/3.0.0.nix b/pkgs/servers/http/couchdb/3.0.0.nix
> @@ -0,0 +1,52 @@
> [...]
> +    mkdir -p $out
> +    cp -r rel/couchdb/* $out
> +    wrapProgram $out/bin/couchdb --suffix PATH : ${bash}/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A database that uses JSON for documents, JavaScript for MapReduce queries, and regular HTTP for an API";
> +    homepage = http://couchdb.apache.org;

unquoted urls are deprecated by https://github.com/NixOS/rfcs/pull/45/. Please use double-quotes.
