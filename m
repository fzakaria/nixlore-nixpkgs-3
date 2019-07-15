From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bro: 2.5.5 -> 2.6.2
Date: Mon, 15 Jul 2019 20:49:01 +0000
Message-ID: <62695.rc303629584@nixpkgs.nixlore.dev>
In-Reply-To: <62695.patch.6767f66303db@nixpkgs.nixlore.dev>
References: <62695@nixpkgs.nixlore.dev> <62695.patch.6767f66303db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62695#discussion_r303629584
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/bro/default.nix b/pkgs/applications/networking/ids/bro/default.nix
> @@ -2,16 +2,20 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ cmake flex bison file ];
>    buildInputs = [ openssl libpcap perl zlib curl geoip gperftools python swig ];
>  
> +  # Indicate where to install the python bits, since it can't put them in the "usual"
> +  # locations as those paths are read-only.
> +  cmakeFlags = [ "-DPY_MOD_INSTALL_DIR=${placeholder "out"}/${python.sitePackages}" ];

Most Zeek/Bro installation come with the *auxiliary tools*, like `bro-cut`. Thus, the `"-DINSTALL_AUX_TOOLS:BOOL=true"` cmake flag should be added.
