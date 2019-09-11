From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Named Data Networking (NDN) Tools
Date: Wed, 11 Sep 2019 10:03:06 +0000
Message-ID: <26923.rc323159169@nixpkgs.nixlore.dev>
In-Reply-To: <26923.patch.884593b3c727@nixpkgs.nixlore.dev>
References: <26923@nixpkgs.nixlore.dev> <26923.patch.884593b3c727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26923#discussion_r323159169
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/named-data/nfd/default.nix b/pkgs/servers/named-data/nfd/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "named-data";
> +    repo = "NFD";
> +    rev = "NFD-${version}";
> +    sha256 = "0y86x9h6wk2n9cfxgnmm0h89kjdv01i7pbf189354yc2ylndmbgh";
> +  };
> +  buildInputs = [ wafHook
> +                  libpcap doxygen boost pkgconfig python pythonPackages.sphinx
> +                  openssl ndn-cxx ];

```
nativeBuildInputs = [ wafHook doxygen pkgconfig python pythonPackages.sphinx ];
```
