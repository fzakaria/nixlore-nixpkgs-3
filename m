From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcal: init at 1.7
Date: Tue, 20 Feb 2018 22:01:13 +0000
Message-ID: <35230.rc169474562@nixpkgs.nixlore.dev>
In-Reply-To: <35230.patch.74029a21bf01@nixpkgs.nixlore.dev>
References: <35230@nixpkgs.nixlore.dev> <35230.patch.74029a21bf01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35230#discussion_r169474562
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

`makeFlags = [ "CC=cc" ];` hopefully fixes darwin.
