From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Named Data Networking (NDN) Tools
Date: Wed, 11 Sep 2019 10:04:35 +0000
Message-ID: <26923.rc323159746@nixpkgs.nixlore.dev>
In-Reply-To: <26923.patch.884593b3c727@nixpkgs.nixlore.dev>
References: <26923@nixpkgs.nixlore.dev> <26923.patch.884593b3c727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26923#discussion_r323159746
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/named-data/repo-ng/default.nix b/pkgs/tools/networking/named-data/repo-ng/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "named-data";
> +    repo = "repo-ng";
> +    rev = "3c843162f812ea22972d82fe7a834fac3f3ae2d5";
> +    sha256 = "0pdinvq3cf458bmm2mxdlidrmmr38in1563ra8q0ch3wp45va2di";
> +  };
> +  buildInputs = [ wafHook libpcap openssl doxygen boost sqlite pkgconfig
> +                  python pythonPackages.sphinx ndn-cxx ];

```
nativeBuildInputs = [ wafHook doxygen pkgconfig python pythonPackages.sphinx ];
```
