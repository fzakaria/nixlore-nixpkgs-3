From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Drop liblapack dependency
Date: Mon, 23 Apr 2018 21:04:30 +0000
Message-ID: <39384.c383722449@nixpkgs.nixlore.dev>
In-Reply-To: <39384@nixpkgs.nixlore.dev>
References: <39384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39384#issuecomment-383722449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39384&attempt_id=f0d6225c-3070-49c1-a0b1-f414defa17aa)

Attempted: fflas-ffpack

Partial log (click to expand)
```
PASS: test-maxdelayeddim
g++ -DHAVE_CONFIG_H -I. -I..    -O2  -Wall -g  -I..  -I/nix/store/qsvwqchnkvsfg9d0zs2xna8g63xy30ff-givaro-4.0.4/include -fabi-version=6 -fopenmp -c -o test-solve.o test-solve.C
/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash ../libtool  --tag=CXX   --mode=link g++ -O2  -Wall -g  -I..  -I/nix/store/qsvwqchnkvsfg9d0zs2xna8g63xy30ff-givaro-4.0.4/include -fabi-version=6 -fopenmp   -o test-solve test-solve.o  -L/nix/store/qsvwqchnkvsfg9d0zs2xna8g63xy30ff-givaro-4.0.4/lib -lgivaro -lgmp -lgmpxx  -fopenmp -lopenblas
libtool: link: g++ -O2 -Wall -g -I.. -I/nix/store/qsvwqchnkvsfg9d0zs2xna8g63xy30ff-givaro-4.0.4/include -fabi-version=6 -fopenmp -o test-solve test-solve.o -fopenmp  -L/nix/store/qsvwqchnkvsfg9d0zs2xna8g63xy30ff-givaro-4.0.4/lib /nix/store/qsvwqchnkvsfg9d0zs2xna8g63xy30ff-givaro-4.0.4/lib/libgivaro.so -lm /nix/store/8r6h7gzccqrd59rzdp7y7hgr388injyw-gmp-6.1.2/lib/libgmpxx.so /nix/store/8r6h7gzccqrd59rzdp7y7hgr388injyw-gmp-6.1.2/lib/libgmp.so /nix/store/07fzvxdh5q2hj27j5f6rxi8gr1pg7qac-gcc-7.3.0-lib/lib/../lib64/libstdc++.so -lopenblas -fopenmp -Wl,-rpath -Wl,/nix/store/qsvwqchnkvsfg9d0zs2xna8g63xy30ff-givaro-4.0.4/lib -Wl,-rpath -Wl,/nix/store/8r6h7gzccqrd59rzdp7y7hgr388injyw-gmp-6.1.2/lib -Wl,-rpath -Wl,/nix/store/07fzvxdh5q2hj27j5f6rxi8gr1pg7qac-gcc-7.3.0-lib/lib/../lib64 -Wl,-rpath -Wl,/nix/store/qsvwqchnkvsfg9d0zs2xna8g63xy30ff-givaro-4.0.4/lib -Wl,-rpath -Wl,/nix/store/8r6h7gzccqrd59rzdp7y7hgr388injyw-gmp-6.1.2/lib -Wl,-rpath -Wl,/nix/store/07fzvxdh5q2hj27j5f6rxi8gr1pg7qac-gcc-7.3.0-lib/lib/../lib64
PASS: test-solve
g++ -DHAVE_CONFIG_H -I. -I..    -O2  -Wall -g  -I..  -I/nix/store/qsvwqchnkvsfg9d0zs2xna8g63xy30ff-givaro-4.0.4/include -fabi-version=6 -fopenmp -c -o test-fgemv.o test-fgemv.C
/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash ../libtool  --tag=CXX   --mode=link g++ -O2  -Wall -g  -I..  -I/nix/store/qsvwqchnkvsfg9d0zs2xna8g63xy30ff-givaro-4.0.4/include -fabi-version=6 -fopenmp   -o test-fgemv test-fgemv.o  -L/nix/store/qsvwqchnkvsfg9d0zs2xna8g63xy30ff-givaro-4.0.4/lib -lgivaro -lgmp -lgmpxx  -fopenmp -lopenblas
libtool: link: g++ -O2 -Wall -g -I.. -I/nix/store/qsvwqchnkvsfg9d0zs2xna8g63xy30ff-givaro-4.0.4/include -fabi-version=6 -fopenmp -o test-fgemv test-fgemv.o -fopenmp  -L/nix/store/qsvwqchnkvsfg9d0zs2xna8g63xy30ff-givaro-4.0.4/lib /nix/store/qsvwqchnkvsfg9d0zs2xna8g63xy30ff-givaro-4.0.4/lib/libgivaro.so -lm /nix/store/8r6h7gzccqrd59rzdp7y7hgr388injyw-gmp-6.1.2/lib/libgmpxx.so /nix/store/8r6h7gzccqrd59rzdp7y7hgr388injyw-gmp-6.1.2/lib/libgmp.so /nix/store/07fzvxdh5q2hj27j5f6rxi8gr1pg7qac-gcc-7.3.0-lib/lib/../lib64/libstdc++.so -lopenblas -fopenmp -Wl,-rpath -Wl,/nix/store/qsvwqchnkvsfg9d0zs2xna8g63xy30ff-givaro-4.0.4/lib -Wl,-rpath -Wl,/nix/store/8r6h7gzccqrd59rzdp7y7hgr388injyw-gmp-6.1.2/lib -Wl,-rpath -Wl,/nix/store/07fzvxdh5q2hj27j5f6rxi8gr1pg7qac-gcc-7.3.0-lib/lib/../lib64 -Wl,-rpath -Wl,/nix/store/qsvwqchnkvsfg9d0zs2xna8g63xy30ff-givaro-4.0.4/lib -Wl,-rpath -Wl,/nix/store/8r6h7gzccqrd59rzdp7y7hgr388injyw-gmp-6.1.2/lib -Wl,-rpath -Wl,/nix/store/07fzvxdh5q2hj27j5f6rxi8gr1pg7qac-gcc-7.3.0-lib/lib/../lib64
building of '/nix/store/3107lzq4mpd8iq8pb3vbcaq4c79lcnjq-fflas-ffpack-2.3.2.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/3107lzq4mpd8iq8pb3vbcaq4c79lcnjq-fflas-ffpack-2.3.2.drv' failed
```
