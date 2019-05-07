From: "magenbluten" <magenbluten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: 5.11.3 -> 6.1.2
Date: Tue, 07 May 2019 08:43:42 +0000
Message-ID: <58834.rc281529068@nixpkgs.nixlore.dev>
In-Reply-To: <58834.rc279294702@nixpkgs.nixlore.dev>
References: <58834@nixpkgs.nixlore.dev> <58834.rc279294702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58834#discussion_r281529068
X-GitHub-Login: magenbluten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -106,5 +106,6 @@ stdenv.mkDerivation rec {
>      license = licenses.bsd3;
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ cstrahan ma27 ];
> +    broken = true;

@Ma27 if you could disable the rocksdb plugin or `fix` the CMakefile to link against `-lrocksdb` and not `-lrocksdb_lite` everything should work as expected. However, the rocksdb plugin says it wants rocksdb 5.7.2 afair, this is also outdated. the current release of osquery is 3.3.2 whereas the nixpkg version is 3.2.9.
