From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstdmt: init at 0.3
Date: Wed, 01 Mar 2017 02:54:22 +0000
Message-ID: <23311.rc103601617@nixpkgs.nixlore.dev>
In-Reply-To: <23311.patch.bb46cde8595f@nixpkgs.nixlore.dev>
References: <23311@nixpkgs.nixlore.dev> <23311.patch.bb46cde8595f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23311#discussion_r103601617
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstdmt/default.nix b/pkgs/tools/compression/zstdmt/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out/bin/
> +    mv zstdmt lz4mt $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Multithreading Library for LZ4, LZ5 and ZStandard";
> +    homepage = https://github.com/mcmilk/zstdmt;
> +    license = with licenses; [ bsd2 ];

Since it is just one license; could do license = licenses.bsd2 but ofc that is preference unless reviewer requires it :)
