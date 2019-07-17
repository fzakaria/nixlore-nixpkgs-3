From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Wed, 17 Jul 2019 12:17:10 +0000
Message-ID: <61438.rc304369180@nixpkgs.nixlore.dev>
In-Reply-To: <61438.patch.53a4c3511bd7@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.patch.53a4c3511bd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r304369180
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/thrift/0.10.nix b/pkgs/development/libraries/thrift/0.10.nix
> @@ -0,0 +1,39 @@
> [...]
> +    url = "https://archive.apache.org/dist/thrift/${version}/${name}.tar.gz";
> +    sha256 = "02x1xw0l669idkn6xww39j60kqxzcbmim4mvpb5h9nz8wqnx1292";
> +  };
> +
> +  #enableParallelBuilding = true; problems on hydra
> +
> +  # Workaround to make the python wrapper not drop this package:
> +  # pythonFull.buildEnv.override { extraLibs = [ thrift ]; }

That's not how it should be done. Apparently this provides Python bindings. Those bindings should be made available via `python-packages.nix`.
