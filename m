From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost170: Fix cmake files
Date: Wed, 04 Dec 2019 21:31:37 +0000
Message-ID: <73940.c561848119@nixpkgs.nixlore.dev>
In-Reply-To: <73940@nixpkgs.nixlore.dev>
References: <73940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73940#issuecomment-561848119
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried the test from the title and this doesn't seem to fix it:
> 
> ```
> -- Found Boost 1.70.0 at /nix/store/igmy3x78mabgr6r27zyiklmb78j7rpxg-boost-1.70.0-dev/lib/cmake/Boost-1.70.0
> --   Requested configuration: QUIET REQUIRED COMPONENTS filesystem;system;program_options;thread;date_time
> -- Found boost_headers 1.70.0 at /nix/store/igmy3x78mabgr6r27zyiklmb78j7rpxg-boost-1.70.0-dev/lib/cmake/boost_headers-1.70.0
> -- Found boost_filesystem 1.70.0 at /nix/store/igmy3x78mabgr6r27zyiklmb78j7rpxg-boost-1.70.0-dev/lib/cmake/boost_filesystem-1.70.0
> -- No suitable boost_filesystem variant has been identified!
> --   libboost_filesystem.so.1.70.0 (shared, BUILD_SHARED_LIBS not ON, set Boost_USE_STATIC_LIBS=OFF to override)
> CMake Error at /nix/store/igmy3x78mabgr6r27zyiklmb78j7rpxg-boost-1.70.0-dev/lib/cmake/Boost-1.70.0/BoostConfig.cmake:95 (find_package):
>   Found package configuration file:
> 
>     /nix/store/igmy3x78mabgr6r27zyiklmb78j7rpxg-boost-1.70.0-dev/lib/cmake/boost_filesystem-1.70.0/boost_filesystem-config.cmake
> 
>   but it set boost_filesystem_FOUND to FALSE so package "boost_filesystem" is
>   considered to be NOT FOUND.  Reason given by package:
> 
>   No suitable build variant has been found.
> 
> Call Stack (most recent call first):
>   /nix/store/igmy3x78mabgr6r27zyiklmb78j7rpxg-boost-1.70.0-dev/lib/cmake/Boost-1.70.0/BoostConfig.cmake:124 (boost_find_dependency)
>   /nix/store/0rwxndjblrj8ashnfv0g9sxcnv2mdiw3-cmake-3.15.4/share/cmake-3.15/Modules/FindBoost.cmake:443 (find_package)
>   CMakeLists.txt:3 (find_package)
> 
> 
> -- Configuring incomplete, errors occurred!
> See also "/build/CMakeLists.txt/build/CMakeFiles/CMakeOutput.log".
> builder for '/nix/store/2b30n09c4j0l07vaa80a437q4p03lx52-boost-cmake-example-0.0.1.drv' failed with exit code 1
> ```
> 
> It does, however, work for `boost169` and `boost171`.

Hm. That's very weird. Worked for me. I'm gonna check that again. Thanks for trying it out!
