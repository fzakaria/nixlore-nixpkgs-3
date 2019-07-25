From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Thu, 25 Jul 2019 03:37:24 +0000
Message-ID: <61438.rc307103003@nixpkgs.nixlore.dev>
In-Reply-To: <61438.rc304369180@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.rc304369180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r307103003
X-GitHub-Login: workflow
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

Thanks for pointing that out!

Would you be okay if I look at that in a separate PR?

All I did here with `thrift` here is to reactivate the existing `0.10` thrift from `nixpkgs`, it's the vanilla `thrift 0.10` so to speak.
