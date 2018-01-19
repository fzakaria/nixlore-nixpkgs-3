From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i2pd: 2.15.0 -> 2.17.0
Date: Fri, 19 Jan 2018 22:24:12 +0000
Message-ID: <34063.rc162747040@nixpkgs.nixlore.dev>
In-Reply-To: <34063.patch.b45a117bd372@nixpkgs.nixlore.dev>
References: <34063@nixpkgs.nixlore.dev> <34063.patch.b45a117bd372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34063#discussion_r162747040
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/i2pd/default.nix b/pkgs/tools/networking/i2pd/default.nix
> @@ -1,19 +1,19 @@
> [...]
>      repo = pname;
>      rev = version;
> -    sha256 = "02nyk76q2ag0495ph62i0jij27nxpy6qvryjp25wah8f69k7bgfs";
> +    sha256 = "1yl5h7mls50vkg7x5510mljmgsm02arqhcanwkrqw4ilwvcp1mgz";
>    };
>  
> -  buildInputs = [ boost zlib openssl ];
> +  buildInputs = [ boost165 zlib openssl ];

Thank you! Please override versions in `all-packages.nix`, like this:
https://github.com/NixOS/nixpkgs/blob/836951fc14e56c62cf5706d20ede240223db8f83/pkgs/top-level/all-packages.nix#L790-L792
