From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slic3r-prusa3d: 1.40.1 -> 1.41.0
Date: Wed, 03 Oct 2018 18:08:19 +0000
Message-ID: <44077.c426738844@nixpkgs.nixlore.dev>
In-Reply-To: <44077@nixpkgs.nixlore.dev>
References: <44077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44077#issuecomment-426738844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44077&attempt_id=7e46ae94-3cfe-4f90-b0f7-e5a501030f53)

Attempted: slic3r-prusa3d

Partial log (click to expand)
```
/build/source/xs/src/libslic3r/PlaceholderParser.cpp:1000:72:   required from 'Slic3r::client::macro_processor<Iterator>::macro_processor() [with Iterator = __gnu_cxx::__normal_iterator<const char*, std::__cxx11::basic_string<char> >]'
/build/source/xs/src/libslic3r/PlaceholderParser.cpp:1180:33:   required from here
/build/source/xs/src/libslic3r/PlaceholderParser.cpp:462:32: warning: unused variable 'mask' [-Wunused-variable]
             const std::string *mask     = nullptr;
                                ^~~~
[ 95%] Linking CXX static library liblibslic3r.a
[ 95%] Built target libslic3r
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/z0my0l3v811ivgjsi7l589szcmg1yvbv-slic3r-prusa-edition-1.41.0.drv' failed with exit code 2
error: build of '/nix/store/z0my0l3v811ivgjsi7l589szcmg1yvbv-slic3r-prusa-edition-1.41.0.drv' failed
```
