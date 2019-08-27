From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Tue, 27 Aug 2019 02:47:14 +0000
Message-ID: <67187.c525113136@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-525113136
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tdenniston full configure log when I attempt to build this

```
cmake flags: -DCMAKE_FIND_PACKAGE_NO_SYSTEM_PACKAGE_REGISTRY=ON -DCMAKE_FIND_PACKAGE_NO_PACKAGE_REGISTRY=ON -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/7hgm4n1iprbdlpmv1nhvzbd4kk9g67kv-tiledb/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/7hgm4n1iprbdlpmv1nhvzbd4kk9g67kv-tiledb/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/7hgm4n1iprbdlpmv1nhvzbd4kk9g67kv-tiledb/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/7hgm4n1iprbdlpmv1nhvzbd4kk9g67kv-tiledb/share/doc/ -DCMAKE_INSTALL_INFODIR=/nix/store/7hgm4n1iprbdlpmv1nhvzbd4kk9g67kv-tiledb/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/7hgm4n1iprbdlpmv1nhvzbd4kk9g67kv-tiledb/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/7hgm4n1iprbdlpmv1nhvzbd4kk9g67kv-tiledb/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/7hgm4n1iprbdlpmv1nhvzbd4kk9g67kv-tiledb/include -DCMAKE_INSTALL_SBINDIR=/nix/store/7hgm4n1iprbdlpmv1nhvzbd4kk9g67kv-tiledb/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/7hgm4n1iprbdlpmv1nhvzbd4kk9g67kv-tiledb/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/7hgm4n1iprbdlpmv1nhvzbd4kk9g67kv-tiledb/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_DEPLOYMENT_TARGET= -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/mgdjnsrkqgmxqjaqaxgqyqm7fwyi96fk-binutils-2.31.1/bin/strip -DCMAKE_RANLIB=/nix/store/mgdjnsrkqgmxqjaqaxgqyqm7fwyi96fk-binutils-2.31.1/bin/ranlib -DCMAKE_AR=/nix/store/mgdjnsrkqgmxqjaqaxgqyqm7fwyi96fk-binutils-2.31.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/7hgm4n1iprbdlpmv1nhvzbd4kk9g67kv-tiledb
-- The C compiler identification is GNU 7.4.0
-- The CXX compiler identification is GNU 7.4.0
-- Check for working C compiler: /nix/store/hpzj855nkgjvg58nrhq4910sb9q3kss1-gcc-wrapper-7.4.0/bin/gcc
-- Check for working C compiler: /nix/store/hpzj855nkgjvg58nrhq4910sb9q3kss1-gcc-wrapper-7.4.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/hpzj855nkgjvg58nrhq4910sb9q3kss1-gcc-wrapper-7.4.0/bin/g++
-- Check for working CXX compiler: /nix/store/hpzj855nkgjvg58nrhq4910sb9q3kss1-gcc-wrapper-7.4.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Starting TileDB superbuild.
-- Found Bzip2: /nix/store/g8al6vdf21mgfi5774qx6r6cil1j7zr8-bzip2-1.0.6.0.1/lib/libbz2.so
-- Found LZ4: /nix/store/6s41b1kn253k4b8dwlyai76d1cazxcdm-lz4-1.9.1/lib/liblz4.so
-- Found Spdlog: /nix/store/3yw2kclpsx02b9hx6ssbbrwlixf5pdi5-spdlog-0.17.0/include
-- Found Zlib: /nix/store/w3wqang215is14xqajycbxmd52b44qkw-zlib-1.2.11/lib/libz.so
-- Found Zstd: /nix/store/aydp0jd0yvg5r5ynsqv1b6i67w736afv-zstd-1.4.1/lib/libzstd.so
-- Found OpenSSL: /nix/store/1g9n3mxrawawa5p9mv8g2baaxjvdg2ag-openssl-1.0.2s/lib/libssl.so /nix/store/1g9n3mxrawawa5p9mv8g2baaxjvdg2ag-openssl-1.0.2s/lib/libcrypto.so
-- Found TBB: /nix/store/g7p34bn41bzmjfi1kabkks8md9bdjx1p-tbb-2019_U8/lib/libtbb.so
-- Found TBB imported target: TBB::tbb
-- searching for catch in /build/TileDB-7236bb2/build/externals/src
-- Found Catch: /build/TileDB-7236bb2/build/externals/src/ep_catch/single_include
-- Not found clang-tidy
-- Not found clang-format
-- Found Doxygen: /nix/store/4b4pxa2l331s2z1qd3wh50a30nw22swn-doxygen-1.8.15/bin/doxygen (found version "1.8.15") found components:  doxygen missing components:  dot
-- Install prefix is /nix/store/7hgm4n1iprbdlpmv1nhvzbd4kk9g67kv-tiledb
-- Configuring done
-- Generating done
```
