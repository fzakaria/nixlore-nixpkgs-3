From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pipelinedb: init at 1.0.0-13
Date: Thu, 28 Mar 2019 13:52:10 +0000
Message-ID: <58441.rc270011271@nixpkgs.nixlore.dev>
In-Reply-To: <58441.patch.d4d710c1ab00@nixpkgs.nixlore.dev>
References: <58441@nixpkgs.nixlore.dev> <58441.patch.d4d710c1ab00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58441#discussion_r270011271
X-GitHub-Login: symphorien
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

It seems like you install nothing in $out/bin
