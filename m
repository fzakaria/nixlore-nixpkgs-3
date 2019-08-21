From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Wed, 21 Aug 2019 23:30:46 +0000
Message-ID: <67187.r278108659@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#pullrequestreview-278108659
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

essentially, i would do this:

Also, python and gtest (they use catch) aren't needed. They might be needed for the bindings, but for the base .so, you dont need it.

  tiledb expression
```
{ stdenv, fetchFromGitHub
, boost
, bzip2
, catch2
, clang-tools
, cmake
, doxygen
, libpqxx
, lz4
, openssl
, spdlog_0
, tbb
, zlib
, zstd
}:

stdenv.mkDerivation rec {
  name = "tiledb";
  version = "1.5.1";

  src = fetchFromGitHub {
    owner = "TileDB-Inc";
    repo = "TileDB";
    rev = version;
    sha256 = "0ky0dcv1w1jn1cjn3819aq9xyd2wg80aagf2flxmd916flgr9zjl";
  };

  nativeBuildInputs = [ clang-tools cmake doxygen ];

  buildInputs = [ catch2 zlib lz4 bzip2 zstd spdlog_0 tbb openssl boost libpqxx ];

  # emulate the process of pulling catch down
  postPatch = ''
    mkdir -p build/externals/src/ep_catch
    ln -sf ${catch2}/include/catch2 build/externals/src/ep_catch/single_include
  '';

  makeTarget = "tiledb";
  installTargets = [ "-C tiledb install" ];

  meta = with stdenv.lib; {
    description = "TileDB allows you to manage the massive dense and sparse multi-dimensional array data";
    homepage = https://github.com/TileDB-Inc/TileDB;
    license = licenses.mit;
    maintainers = with maintainers; [ rakesh4g ];
  };
}
```
