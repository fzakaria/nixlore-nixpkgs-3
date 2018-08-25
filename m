From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mbrola: init at 3.0.1h
Date: Sat, 25 Aug 2018 21:22:05 +0000
Message-ID: <45580.rc212809333@nixpkgs.nixlore.dev>
In-Reply-To: <45580.patch.260bb072119b@nixpkgs.nixlore.dev>
References: <45580@nixpkgs.nixlore.dev> <45580.patch.260bb072119b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45580#discussion_r212809333
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mbrola/default.nix b/pkgs/applications/misc/mbrola/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +let
> +	TCTS = "https://tcts.fpms.ac.be/synthesis/mbrola";
> +
> +	# debian provides manpage and libstrongexit.so
> +	# read https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=856331;msg=5
> +	deb = fetchurl {
> +		url = "http://http.debian.net/debian/pool/non-free/m/mbrola/mbrola_3.01h+2-3.debian.tar.xz";

The syntax is still not idiomatic. Try indenting with hnix.
