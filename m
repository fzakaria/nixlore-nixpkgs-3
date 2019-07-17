From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Wed, 17 Jul 2019 10:21:54 +0000
Message-ID: <61438.rc304327087@nixpkgs.nixlore.dev>
In-Reply-To: <61438.patch.72330fc275a7@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.patch.72330fc275a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r304327087
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/scylladb/default.nix b/pkgs/servers/scylladb/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +   libpciaccess
> +   snappy
> +   libtool
> +   thrift-0_10
> +  ];
> +
> +  configurePhase = ''
> +     patchShebangs ./configure.py

Maybe move this to the `prePatchPhase` or at least `preConfigure`. The main point being don't override `configurePhase` as that can cause problems and skip steps.
