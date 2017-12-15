From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquibase-3.5.3 (update) adding PostgreSQL support
Date: Fri, 15 Dec 2017 03:57:11 +0000
Message-ID: <32688.rc157119932@nixpkgs.nixlore.dev>
In-Reply-To: <32688.patch.960a1adca20f@nixpkgs.nixlore.dev>
References: <32688@nixpkgs.nixlore.dev> <32688.patch.960a1adca20f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32688#discussion_r157119932
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/liquibase/default.nix b/pkgs/development/tools/database/liquibase/default.nix
> @@ -1,12 +1,14 @@
>  { stdenv, fetchurl, writeText, jre, makeWrapper, fetchMavenArtifact
> -, mysqlSupport ? true, mysql_jdbc ? null }:
> +, mysqlSupport ? true, mysql_jdbc ? null
> +, postgresSupport ? true, postgresql_jdbc ? null }:

Would rename to `postgresqlSupport` to keep the same naming.
