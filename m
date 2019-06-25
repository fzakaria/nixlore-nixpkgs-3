From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SPAdes: init at 3.13.1
Date: Tue, 25 Jun 2019 16:00:50 +0000
Message-ID: <63082.rc297267432@nixpkgs.nixlore.dev>
In-Reply-To: <63082.patch.69e480b36c1c@nixpkgs.nixlore.dev>
References: <63082@nixpkgs.nixlore.dev> <63082.patch.69e480b36c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63082#discussion_r297267432
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/spades/default.nix b/pkgs/applications/science/biology/spades/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "3.13.1";
> +
> +  src = fetchurl {
> +    url = "http://cab.spbu.ru/files/release${version}/${pname}-${version}.tar.gz";
> +    sha256 = "0giayz197lmq2108filkn9izma3i803sb3iskv9hs5snzdr9p8ld";
> +  };
> +
> +  buildInputs = [ zlib bzip2 cmake ];

cmake should go in `nativeBuildInputs`
