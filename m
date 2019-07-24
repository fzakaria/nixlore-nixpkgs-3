From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Wed, 24 Jul 2019 02:07:58 +0000
Message-ID: <61438.rc306601878@nixpkgs.nixlore.dev>
In-Reply-To: <61438.rc304327087@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.rc304327087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r306601878
X-GitHub-Login: workflow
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

Turns out `patchShebangs` *is* needed, I just happened to have the binary on my system and no sandboxing. Moved this into the `postPatch` phase as you recommended.
