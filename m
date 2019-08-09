From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Fri, 09 Aug 2019 10:58:40 +0000
Message-ID: <65222.rc312429381@nixpkgs.nixlore.dev>
In-Reply-To: <65222.patch.edf389d92b06@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev> <65222.patch.edf389d92b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#discussion_r312429381
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  # The cmake setup-hook uses $out/lib by default, this is not the case here.
> +  preConfigure = optionalString stdenv.isDarwin ''
> +    cmakeFlagsArray+=("-DCMAKE_INSTALL_NAME_DIR=$out/lib/mariadb")
> +  '';
> +
> +  nativeBuildInputs = [ cmake ];
> +  propagatedBuildInputs = [ openssl zlib ] ++ (if isVer3 then [ curl ] else [ ]);

` ++ optional isVer3 curl`
