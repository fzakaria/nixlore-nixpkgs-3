From: "totten" <totten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mysql80: init at 8.0.17
Date: Mon, 05 Aug 2019 20:31:14 +0000
Message-ID: <65221.rc310779313@nixpkgs.nixlore.dev>
In-Reply-To: <65221.rc310383911@nixpkgs.nixlore.dev>
References: <65221@nixpkgs.nixlore.dev> <65221.rc310383911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65221#discussion_r310779313
X-GitHub-Login: totten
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

Thanks @aanderse , that does seem cleaner. :)  I pushed the updates for `pname`, `url`, and `homepage`.
