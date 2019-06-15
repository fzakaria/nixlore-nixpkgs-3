From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Updated proj to 6.1.0
Date: Sat, 15 Jun 2019 18:44:20 +0000
Message-ID: <63134.rc294056220@nixpkgs.nixlore.dev>
In-Reply-To: <63134.patch.541ec0c8c240@nixpkgs.nixlore.dev>
References: <63134@nixpkgs.nixlore.dev> <63134.patch.541ec0c8c240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63134#discussion_r294056220
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -1,15 +1,16 @@
> [...]
> -    sha256 = "0q3ydh2j8qhwlxmnac72pg69rw2znbi5b6k5wama8qmwzycr94gg";
> +    url = https://download.osgeo.org/proj/proj-6.1.0.tar.gz;
> +    sha256 = "0240g1jdqj6qj40sjrz8bwi0nhzb8irvv71llhyz1lhr8g2naqb7";
>    };
>  
>    doCheck = stdenv.is64bit;
>  
> +  buildInputs = [ sqlite pkg-config ];

pkg-config belongs to `nativeBuildInputs`.
