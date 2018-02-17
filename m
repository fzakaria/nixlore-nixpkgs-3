From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxscale: init at 2.1.17
Date: Sat, 17 Feb 2018 19:49:32 +0000
Message-ID: <33835.rc168931169@nixpkgs.nixlore.dev>
In-Reply-To: <33835.rc168918476@nixpkgs.nixlore.dev>
References: <33835@nixpkgs.nixlore.dev> <33835.rc168918476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33835#discussion_r168931169
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/maxscale/default.nix b/pkgs/tools/networking/maxscale/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +  ];
> +
> +  CFLAGS = "-std=gnu99";
> +
> +  enableParallelBuilding = true;
> +
> +  postInstall = ''
> +    patchelf --set-rpath ${stdenv.lib.makeLibraryPath [ curl gcc.cc.lib glibc jemalloc kerberos openssl pcre2 zlib ]}:${mariadb.connector-c}/lib/mariadb:$out/lib/maxscale $out/bin/dbfwchk

In the end of packet build the following message appears:
`
-- Installing: /nix/store/xgjzyvw7y1f4jh3sx1jkd46c51y5qf1y-maxscale-2.1.13/bin/maxadmin
-- Set runtime path of "/nix/store/xgjzyvw7y1f4jh3sx1jkd46c51y5qf1y-maxscale-2.1.13/bin/maxadmin" to ":/nix/store/xgjzyvw7y1f4jh3sx1jkd46c51y5qf1y-maxscale-2.1.13//nix/store/xgjzyvw7y1f4jh3sx1jkd46c51y5qf1y-maxscale-2.1.13/lib/maxscale
`
And as result, incorrect path to libmaxscale-common.so.1.0.0 library is written. Maybe there's another way to avoid this problem?
