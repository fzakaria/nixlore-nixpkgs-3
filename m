From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcal: init at 1.7
Date: Tue, 20 Feb 2018 23:04:50 +0000
Message-ID: <35230.rc169489634@nixpkgs.nixlore.dev>
In-Reply-To: <35230.rc169474562@nixpkgs.nixlore.dev>
References: <35230@nixpkgs.nixlore.dev> <35230.rc169474562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35230#discussion_r169489634
X-GitHub-Login: Mic92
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

But actually `-m64` should be skipped on `aarch64`. This could be fixed upstream.
