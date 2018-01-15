From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netsniff-ng: 0.6.2 -> 0.6.3
Date: Mon, 15 Jan 2018 13:35:08 +0000
Message-ID: <33881.rc161519331@nixpkgs.nixlore.dev>
In-Reply-To: <33881.patch.ff94353e8400@nixpkgs.nixlore.dev>
References: <33881@nixpkgs.nixlore.dev> <33881.patch.ff94353e8400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33881#discussion_r161519331
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netsniff-ng/default.nix b/pkgs/tools/networking/netsniff-ng/default.nix
> @@ -20,6 +20,9 @@ stdenv.mkDerivation rec {
>      libnetfilter_conntrack libpcap libsodium liburcu ncurses perl
>      pkgconfig zlib ];
>  
> +  # trafgen can call out to cpp to process config files.
> +  propagatedBuildInputs = [ stdenv.cc ];

Just putting `stdenv.cc` in `propagatedBuildInputs` won't make it available at runtime. You need to either patch the source to use nix-store path or use `wrapProgram`.
