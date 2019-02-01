From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo4j: 3.4.10 -> 3.5.2
Date: Fri, 01 Feb 2019 15:03:10 +0000
Message-ID: <55047.rc253080056@nixpkgs.nixlore.dev>
In-Reply-To: <55047.rc253054967@nixpkgs.nixlore.dev>
References: <55047@nixpkgs.nixlore.dev> <55047.rc253054967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55047#discussion_r253080056
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/neo4j/default.nix b/pkgs/servers/nosql/neo4j/default.nix
> @@ -4,21 +4,22 @@ with stdenv.lib;
> [...]
>  
> +
>    installPhase = ''
>      mkdir -p "$out/share/neo4j"
>      cp -R * "$out/share/neo4j"
>  
>      mkdir -p "$out/bin"
> -    for NEO4J_SCRIPT in neo4j neo4j-admin neo4j-import neo4j-shell cypher-shell

yup, this was [dropped in 3.4.11](https://neo4j.com/release-notes/neo4j-3-4-11/), and was considered deprecated a while before that.
