From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: 10.2.17 -> 10.3.15
Date: Tue, 04 Jun 2019 15:52:25 +0000
Message-ID: <44343.rc290370182@nixpkgs.nixlore.dev>
In-Reply-To: <44343.rc290364035@nixpkgs.nixlore.dev>
References: <44343@nixpkgs.nixlore.dev> <44343.rc290364035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44343#discussion_r290370182
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14358,7 +14358,7 @@ in
>  
>    mariadb = callPackage ../servers/sql/mariadb {
>      asio = asio_1_10;
> -    jemalloc = jemalloc.override ({ disableInitExecTls = true; });
> +    jemalloc = jemalloc450.override ({ disableInitExecTls = true; });

fixed this error:
```
-- Looking for malloc_stats_print in jemalloc_pic
-- Looking for malloc_stats_print in jemalloc_pic - found
-- Performing Test JEMALLOC_OK
-- Performing Test JEMALLOC_OK - Failed
CMake Error at storage/tokudb/CMakeLists.txt:63 (MESSAGE):
  static jemalloc_pic.a can only be used up to jemalloc 4

-- Configuring incomplete, errors occurred!
See also "/build/mariadb-10.3.15/build/CMakeFiles/CMakeOutput.log".
See also "/build/mariadb-10.3.15/build/CMakeFiles/CMakeError.log".
```
