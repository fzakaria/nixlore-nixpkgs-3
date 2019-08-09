From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Fri, 09 Aug 2019 10:59:45 +0000
Message-ID: <65222.rc312429704@nixpkgs.nixlore.dev>
In-Reply-To: <65222.patch.edf389d92b06@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev> <65222.patch.edf389d92b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#discussion_r312429704
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    ];
> +    inherit sha256;
> +  };
> +
> +  cmakeFlags = [
> +    "-DWITH_EXTERNAL_ZLIB=ON"
> +    "-DMYSQL_UNIX_ADDR=/run/mysqld/mysqld.sock"
> +  ] ++ (if isVer3 then [ "-DWITH_CURL=ON" ] else [ ]);

`optional isVer3 "-DWITH_CURL=ON"`
