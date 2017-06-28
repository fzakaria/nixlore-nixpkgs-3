From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Named Data Networking (NDN) Tools
Date: Wed, 28 Jun 2017 16:52:17 +0000
Message-ID: <26923.rc124595359@nixpkgs.nixlore.dev>
In-Reply-To: <26923.rc124557195@nixpkgs.nixlore.dev>
References: <26923@nixpkgs.nixlore.dev> <26923.rc124557195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26923#discussion_r124595359
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/named-data/nfd/default.nix b/pkgs/servers/named-data/nfd/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "0k6lz7p8vpf97k3nqy8s6fyjg6iqvgbx8jwhrdwpfsf1kwbiw291";
> +  };
> +  buildInputs = [ libpcap doxygen boost pkgconfig python pythonPackages.sphinx
> +                  openssl ndn-cxx ];
> +  preConfigure = ''
> +    patchShebangs waf
> +    ./waf configure \
> +      --boost-includes=${boost.dev}/include \

Just this one, or in all of the configures?
