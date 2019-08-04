From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mysql80: init at 8.0.17
Date: Sun, 04 Aug 2019 11:58:16 +0000
Message-ID: <65221.rc310383911@nixpkgs.nixlore.dev>
In-Reply-To: <65221.patch.4a45ebac41ab@nixpkgs.nixlore.dev>
References: <65221@nixpkgs.nixlore.dev> <65221.patch.4a45ebac41ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65221#discussion_r310383911
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mysql/8.0.x.nix b/pkgs/servers/sql/mysql/8.0.x.nix
> @@ -0,0 +1,94 @@
> [...]
> +, pkgconfig
> +, cctools, CoreServices, developer_cmds }:
> +
> +# Note: zlib is not required; MySQL can use an internal zlib.
> +
> +let
> +self = stdenv.mkDerivation rec {
> +  name = "mysql-${version}";

Please use `pname = "mysql";` instead as `name = "${pname}-${version}";` is already implied.
