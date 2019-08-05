From: "totten" <totten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mysql80: init at 8.0.17
Date: Mon, 05 Aug 2019 20:40:45 +0000
Message-ID: <65221.rc310782725@nixpkgs.nixlore.dev>
In-Reply-To: <65221.rc310394295@nixpkgs.nixlore.dev>
References: <65221@nixpkgs.nixlore.dev> <65221.rc310394295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65221#discussion_r310782725
X-GitHub-Login: totten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14594,6 +14594,13 @@ in
>      boost = boost159;
>    };
>  
> +  mysql80 = callPackage ../servers/sql/mysql/8.0.x.nix {
> +    inherit (darwin) cctools developer_cmds;
> +    inherit (darwin.apple_sdk.frameworks) CoreServices;
> +    boost = boost169;
> +    stdenv = pkgs.clangStdenv;

Re: `boost`: mysql 8.0.16 seemed to be a bit particular about this. The [release notes](https://dev.mysql.com/doc/relnotes/mysql/8.0/en/news-8-0-16.html) specify the use of boost 1.6.9. With either default `boost` (aka `boost167`) or newer `boost170`, the build fails with a message like this:
```
-- BOOST_INCLUDE_DIR /nix/store/h6rp8r64zdndyy4hfpd3zbdav4bpqs2x-boost-1.67.0-dev/include
-- LOCAL_BOOST_DIR
-- LOCAL_BOOST_ZIP
-- Could not find (the correct version of) boost.
-- MySQL currently requires boost_1_69_0

CMake Error at cmake/boost.cmake:103 (MESSAGE):
  You can download it with -DDOWNLOAD_BOOST=1 -DWITH_BOOST=<directory>

  This CMake script will look for boost in <directory>.  If it is not there,
  it will download and unpack it (in that directory) for you.

  If you are inside a firewall, you may need to use an https proxy:

  export https_proxy=http://example.com:80

Call Stack (most recent call first):
  cmake/boost.cmake:291 (COULD_NOT_FIND_BOOST)
  CMakeLists.txt:836 (INCLUDE)
```
(*I'm pretty sure this error was the same regardless of host platform and of other build options.*)
