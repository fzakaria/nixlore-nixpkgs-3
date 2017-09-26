From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] icinga2: init at 2.7.0
Date: Tue, 26 Sep 2017 16:01:52 +0000
Message-ID: <29577.rc141103278@nixpkgs.nixlore.dev>
In-Reply-To: <29577.patch.0ca9fbfea08c@nixpkgs.nixlore.dev>
References: <29577@nixpkgs.nixlore.dev> <29577.patch.0ca9fbfea08c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29577#discussion_r141103278
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/icinga2/default.nix b/pkgs/servers/monitoring/icinga2/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +     "-DICINGA2_PLUGINDIR=plugins"
> +  ];
> +
> +  preConfigure = ''
> +    export MYSQL_INCLUDE_DIR=${mysql}/include/mysql
> +  '';
> +
> +  buildInputs = [ cmake boost yajl openssl flex bison mysql postgresql ];

cmake should be in nativeBuildInputs instead. Not sure about flex and bison but probably those too.
