From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcal: init at 1.7
Date: Tue, 20 Feb 2018 22:56:42 +0000
Message-ID: <35230.rc169487888@nixpkgs.nixlore.dev>
In-Reply-To: <35230.rc169474562@nixpkgs.nixlore.dev>
References: <35230@nixpkgs.nixlore.dev> <35230.rc169474562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35230#discussion_r169487888
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/bcal/default.nix b/pkgs/applications/science/math/bcal/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nativeBuildInputs = [ python3Packages.pytest ];
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    python3 -m pytest test.py
> +  '';
> +
> +  installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];

OK, thank you. Let's see if this works. Additionally, If I'm not mistaken the `-m64` flag leaves us only with `x86_64` systems which is why `aarch64` fails. How would I best go on with specifiying this in the meta section?
