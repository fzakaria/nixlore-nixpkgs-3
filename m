From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] color_coded: init at 2017-10-30
Date: Mon, 11 Jun 2018 21:17:42 +0000
Message-ID: <33060.c396390360@nixpkgs.nixlore.dev>
In-Reply-To: <33060@nixpkgs.nixlore.dev>
References: <33060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33060#issuecomment-396390360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33060&attempt_id=311fded6-8b6a-4586-ae23-a717705ec0c4)

Attempted: vimPlugins.color_coded

Partial log (click to expand)
```
CMakeFiles/color_coded_config_test.dir/test/src/config/main.cpp.o: In function `color_coded::clang::detail::resource_impl<CXString>::deleter(CXString&)':
main.cpp:(.text._ZN11color_coded5clang6detail13resource_implI8CXStringE7deleterERS3_[_ZN11color_coded5clang6detail13resource_implI8CXStringE7deleterERS3_]+0x4): undefined reference to `clang_disposeString'
CMakeFiles/color_coded_config_test.dir/test/src/config/main.cpp.o: In function `color_coded::clang::translation_unit::~translation_unit()':
main.cpp:(.text._ZN11color_coded5clang16translation_unitD2Ev[_ZN11color_coded5clang16translation_unitD5Ev]+0x14): undefined reference to `clang_disposeTranslationUnit'
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/color_coded_config_test.dir/build.make:128: color_coded_config_test] Error 1
make[1]: *** [CMakeFiles/Makefile2:105: CMakeFiles/color_coded_config_test.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/gnmb0n86m03wpd3v23ispid8cszg4ccf-vimplugin-color_coded-2017-10-30.drv' failed with exit code 2
error: build of '/nix/store/gnmb0n86m03wpd3v23ispid8cszg4ccf-vimplugin-color_coded-2017-10-30.drv' failed
```
