From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pipelinedb: init at 1.0.0-13
Date: Thu, 28 Mar 2019 14:12:34 +0000
Message-ID: <58441.rc270021944@nixpkgs.nixlore.dev>
In-Reply-To: <58441.rc270011271@nixpkgs.nixlore.dev>
References: <58441@nixpkgs.nixlore.dev> <58441.rc270011271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58441#discussion_r270021944
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pipelinedb.nix b/pkgs/servers/sql/postgresql/ext/pipelinedb.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  preConfigure = ''
> +    substituteInPlace Makefile \
> +      --replace "/usr/lib/libzmq.a" "${zeromq}/lib/libzmq.a"
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

This is required because an issue with PostgreSQL extraPlugins https://github.com/NixOS/nixpkgs/issues/22653; fwiw I have another PR to address it https://github.com/NixOS/nixpkgs/pull/58251
