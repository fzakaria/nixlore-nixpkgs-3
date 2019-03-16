From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] datovka, libisds: init at 4.12.0 and 0.10.8; added maintainer cptMikky
Date: Sat, 16 Mar 2019 12:33:36 +0000
Message-ID: <57031.rc266199794@nixpkgs.nixlore.dev>
In-Reply-To: <57031.patch.c4f703a75d77@nixpkgs.nixlore.dev>
References: <57031@nixpkgs.nixlore.dev> <57031.patch.c4f703a75d77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57031#discussion_r266199794
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/datovka/default.nix b/pkgs/applications/networking/datovka/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    url = "https://secure.nic.cz/files/datove_schranky/${version}/${name}.tar.xz";
> +    sha256 = "1dcs6yk7dflk1dxxbn5hjgc008bpgiqfcgy0cj0fxnpdn0i7za57";
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [ libisds qmake qtbase qtsvg libxml2 ];
> +  NIX_CFLAGS_COMPILE = [ "-I${libxml2.dev}/include/libxml2/" ];

Can you add a comment linking to https://gitlab.labs.nic.cz/datovka/datovka/issues/409?
