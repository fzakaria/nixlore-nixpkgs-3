From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lirc: 0.9.4 -> 0.10.0 + more driver
Date: Thu, 07 Dec 2017 13:19:45 +0000
Message-ID: <32042.rc155517719@nixpkgs.nixlore.dev>
In-Reply-To: <32042.patch.300f6c5943e0@nixpkgs.nixlore.dev>
References: <32042@nixpkgs.nixlore.dev> <32042.patch.300f6c5943e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32042#discussion_r155517719
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lirc/default.nix b/pkgs/development/libraries/lirc/default.nix
> @@ -1,31 +1,41 @@
> [...]
> +    touch lib/lirc/input_map.inc
> +  '';
>  
>    nativeBuildInputs = [ pkgconfig help2man ];
>  
> -  buildInputs = [ alsaLib xlibsWrapper python3 libxslt ];
> +  buildInputs = [ alsaLib xlibsWrapper libxslt systemd libusb libftdi1 ]
> +  ++ (with python3Packages; [ python pyyaml ]);

*Could* have used `with python3.pkgs;`
