From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcptrace: init at 6.6.7
Date: Thu, 21 Feb 2019 19:16:41 +0000
Message-ID: <56160.rc259076079@nixpkgs.nixlore.dev>
In-Reply-To: <56160.patch.204377b03119@nixpkgs.nixlore.dev>
References: <56160@nixpkgs.nixlore.dev> <56160.patch.204377b03119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56160#discussion_r259076079
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tcptrace/default.nix b/pkgs/tools/networking/tcptrace/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchurl {
> +    url = "http://www.tcptrace.org/download/${name}-${version}.tar.gz";
> +    sha256 = "1g8hd6sqwf1f41am5m30kyy0i4wmdzy9ssj7g64s0g4ka500lf33";
> +  };
> +  patches = [
> +    ./debian545595-tcpdump-private-functions.patch
> +    ./debian624296-url-decoding.patch
> +    ./debian829714-reproducible-builds.patch

please use fetchpatch for patches instead of vendoring them.
