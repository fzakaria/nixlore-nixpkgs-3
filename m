From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nsd: 4.1.15 -> 4.1.16
Date: Mon, 22 May 2017 22:17:40 +0000
Message-ID: <26002.rc117858301@nixpkgs.nixlore.dev>
In-Reply-To: <26002.patch.e1d4e27ee957@nixpkgs.nixlore.dev>
References: <26002@nixpkgs.nixlore.dev> <26002.patch.e1d4e27ee957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26002#discussion_r117858301
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/nsd/default.nix b/pkgs/servers/dns/nsd/default.nix
> @@ -13,14 +13,19 @@
> [...]
>    src = fetchurl {
>      url = "http://www.nlnetlabs.nl/downloads/nsd/${name}.tar.gz";
> -    sha256 = "494a862cfcd26a525a4bf06306eb7ab0387b34678ac6d37767507438e3a23a4b";
> +    sha256 = "1cmaddfjb7yr87gjd5yv4d0qng0j97sy5rw5m3zxsp6c4fnng0vz";
>    };
>  
> -  buildInputs = [ libevent openssl ];
> +  patchPhase = ''

You should use `prePatch` or `postPatch` here so you can still pass `patches` to the `mkDerivation` call which is done in the default `patchPhase` that you're replacing here.
