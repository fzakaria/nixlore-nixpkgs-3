From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mariadb: Fix URL for source tarball.
Date: Mon, 03 Jul 2017 06:30:47 +0000
Message-ID: <27076.rc125217051@nixpkgs.nixlore.dev>
In-Reply-To: <27076.patch.cb9fe8ceadbf@nixpkgs.nixlore.dev>
References: <27076@nixpkgs.nixlore.dev> <27076.patch.cb9fe8ceadbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27076#discussion_r125217051
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -18,8 +18,9 @@ common = rec { # attributes common to both builds
>    version = "10.1.21";
>  
>    src = fetchurl {
> -    url    = "https://downloads.mariadb.org/interstitial/mariadb-${version}/source/mariadb-${version}.tar.gz";
> +    url    = "https://downloads.mariadb.org/f/mariadb-${version}/source/mariadb-${version}.tar.gz/from/http%3A//ftp.hosteurope.de/mirror/archive.mariadb.org/?serve";

The new URL looks like requesting a specific mirror, which isn't a nice way...
