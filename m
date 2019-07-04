From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yder: init at 1.4.5
Date: Thu, 04 Jul 2019 19:24:44 +0000
Message-ID: <64156.c508561583@nixpkgs.nixlore.dev>
In-Reply-To: <64156@nixpkgs.nixlore.dev>
References: <64156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64156#issuecomment-508561583
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, still fails, but now during linking the test executable:
```
[100%] Linking C executable yder_test
/nix/store/37786hp65ar94pkml5yv40xa6gmjbkx0-cmake-3.13.4/bin/cmake -E cmake_link_script CMakeFiles/yder_test.dir/link.txt --verbose=y
/nix/store/2p5k5g7byv3vnswwlj5gramgrh31zdgm-clang-wrapper-7.1.0/bin/clang  -Wall -Werror -O3 -DNDEBUG -arch x86_64 -Wl,-search_paths_first -Wl,-headerpad_max_install_names  CMakeFiles/yder_test.dir/test/yder_test.c.o  -o yder_test libyder.1.4.6.dylib /nix/store/ggyq1118bh543dxzfab1bfd1d6zvs626-orcania-2.0.0/lib/liborcania.dylib /nix/store/lv0sjs2f6i3hidphrb2ijnzx1hjm0wwr-check-0.12.0/lib/libcheck.dylib /nix/store/7jmka06vi7mjsgg9i50lgw649azixb8m-subunit-1.1.0/lib/libsubunit.dylib -lm -lrt
ld: library not found for -lrt
```

My new patch might fix it.
