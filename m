From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sonic-pi does not build
Date: Sun, 12 Jun 2016 13:40:22 +0000
Message-ID: <16143.c225435403@nixpkgs.nixlore.dev>
In-Reply-To: <16143@nixpkgs.nixlore.dev>
References: <16143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16143#issuecomment-225435403
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build output:
```
[ 32%] Building C object server/scsynth/CMakeFiles/libscsynth.dir/__/__/external_libraries/TLSF-2.4.6/src/tlsf.c.o
[ 33%] Building CXX object server/scsynth/CMakeFiles/libscsynth.dir/SC_Jack.cpp.o
/tmp/nix-build-supercollider-3.6.6.drv-0/SuperCollider-Source/server/scsynth/SC_Jack.cpp: In member function 'bool SC_JackDriver::GraphOrderChanged()':
/tmp/nix-build-supercollider-3.6.6.drv-0/SuperCollider-Source/server/scsynth/SC_Jack.cpp:683:28: warning: 'jack_nframes_t jack_port_get_total_latency(jack_client_t*, jack_port_t*)' is deprecated (declared at /nix/store/gyfsm386sw4bas5a09bj5zrinyi8j2d8-libjack2-1.9.10/include/jack/jack.h:1223) [-Wdeprecated-declarations]
   jack_nframes_t portLat = jack_port_get_total_latency(mClient, outputs->mPorts[i]);
                            ^
/tmp/nix-build-supercollider-3.6.6.drv-0/SuperCollider-Source/server/scsynth/SC_Jack.cpp:683:83: warning: 'jack_nframes_t jack_port_get_total_latency(jack_client_t*, jack_port_t*)' is deprecated (declared at /nix/store/gyfsm386sw4bas5a09bj5zrinyi8j2d8-libjack2-1.9.10/include/jack/jack.h:1223) [-Wdeprecated-declarations]
   jack_nframes_t portLat = jack_port_get_total_latency(mClient, outputs->mPorts[i]);
                                                                                   ^
[ 33%] Linking CXX static library libscsynth.a
[ 33%] Built target libscsynth
Scanning dependencies of target scsynth
[ 34%] Building CXX object server/scsynth/CMakeFiles/scsynth.dir/scsynth_main.cpp.o
[ 34%] Linking CXX executable scsynth
/nix/store/gyfsm386sw4bas5a09bj5zrinyi8j2d8-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::c_str() const@GLIBCXX_3.4.21'
/nix/store/gyfsm386sw4bas5a09bj5zrinyi8j2d8-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21'
/nix/store/gyfsm386sw4bas5a09bj5zrinyi8j2d8-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21'
/nix/store/gyfsm386sw4bas5a09bj5zrinyi8j2d8-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::size() const@GLIBCXX_3.4.21'
/nix/store/gyfsm386sw4bas5a09bj5zrinyi8j2d8-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::append(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21'
/nix/store/gyfsm386sw4bas5a09bj5zrinyi8j2d8-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@GLIBCXX_3.4.21'
/nix/store/gyfsm386sw4bas5a09bj5zrinyi8j2d8-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string(char const*, std::allocator<char> const&)@GLIBCXX_3.4.21'
/nix/store/gyfsm386sw4bas5a09bj5zrinyi8j2d8-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::~basic_string()@GLIBCXX_3.4.21'
collect2: error: ld returned 1 exit status
server/scsynth/CMakeFiles/scsynth.dir/build.make:101: recipe for target 'server/scsynth/scsynth' failed
make[2]: *** [server/scsynth/scsynth] Error 1
CMakeFiles/Makefile2:3331: recipe for target 'server/scsynth/CMakeFiles/scsynth.dir/all' failed
make[1]: *** [server/scsynth/CMakeFiles/scsynth.dir/all] Error 2
Makefile:160: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/zxbh5j1rcwjm98jkr0bi48agyy09p9bk-supercollider-3.6.6.drv’ failed with exit code 2
error: build of ‘/nix/store/zxbh5j1rcwjm98jkr0bi48agyy09p9bk-supercollider-3.6.6.drv’ failed
```
