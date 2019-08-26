From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Mon, 26 Aug 2019 13:10:12 +0000
Message-ID: <67187.c524854055@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-524854055
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @tdenniston , Thanks. with this now it moves ahead but stops again in

unit-capi-sparse_array.cc:1958:15: error: unused variable 'attributes' [-Werror=unused-variable] const char* attributes[] = {"a2", TILEDB_COORDS};

`[ 68%] Building CXX object test/CMakeFiles/tiledb_unit.dir/src/unit-capi-sparse_array.cc.o
/build/TileDB-45e7e87/test/src/unit-capi-sparse_array.cc: In member function 'void SparseArrayFx::check_invalid_offsets(const string&)':
/build/TileDB-45e7e87/test/src/unit-capi-sparse_array.cc:1958:15: error: unused variable 'attributes' [-Werror=unused-variable]
   const char* attributes[] = {"a2", TILEDB_COORDS};
               ^~~~~~~~~~
cc1plus: all warnings being treated as errors
make[7]: *** [test/CMakeFiles/tiledb_unit.dir/build.make:375: test/CMakeFiles/tiledb_unit.dir/src/unit-capi-sparse_array.cc.o] Error 1
make[6]: *** [CMakeFiles/Makefile2:2207: test/CMakeFiles/tiledb_unit.dir/all] Error 2
make[5]: *** [CMakeFiles/Makefile2:2182: test/CMakeFiles/check.dir/rule] Error 2
make[4]: *** [Makefile:942: check] Error 2
make[3]: *** [CMakeFiles/check.dir/build.make:57: CMakeFiles/check] Error 2
make[2]: *** [CMakeFiles/Makefile2:174: CMakeFiles/check.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:181: CMakeFiles/check.dir/rule] Error 2
make: *** [Makefile:157: check] Error 2
builder for '/nix/store/k2jnzv30c6yvrmzc1djbszh92qi4a6mf-tiledb.drv' failed with exit code 2
error: build of '/nix/store/k2jnzv30c6yvrmzc1djbszh92qi4a6mf-tiledb.drv' failed
`
