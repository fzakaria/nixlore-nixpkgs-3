From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mysql80: init at 8.0.17
Date: Sun, 04 Aug 2019 11:58:57 +0000
Message-ID: <65221.rc310383936@nixpkgs.nixlore.dev>
In-Reply-To: <65221.patch.4a45ebac41ab@nixpkgs.nixlore.dev>
References: <65221@nixpkgs.nixlore.dev> <65221.patch.4a45ebac41ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65221#discussion_r310383936
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mysql/8.0.x.nix b/pkgs/servers/sql/mysql/8.0.x.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +let
> +self = stdenv.mkDerivation rec {
> +  name = "mysql-${version}";
> +  version = "8.0.16";
> +
> +  src = fetchurl {
> +    url = "https://dev.mysql.com/get/Downloads/MySQL-8.0/mysql-8.0.16.tar.gz";

You should use `url = "https://dev.mysql.com/get/Downloads/MySQL-8.0/${pname}-${version}.tar.gz";` so version bumps don't require updating multiple strings.
