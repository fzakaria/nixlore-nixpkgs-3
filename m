From: "sleexyz" <sleexyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: supercollider does not build on unstable
Date: Thu, 02 Jun 2016 04:13:22 +0000
Message-ID: <15797.c223191129@nixpkgs.nixlore.dev>
In-Reply-To: <15797@nixpkgs.nixlore.dev>
References: <15797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15797#issuecomment-223191129
X-GitHub-Login: sleexyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here:

### command
```
nix-env -i supercollider
```
### environment
```
~ nixos-version
16.09pre83796.d541e0d (Flounder)
~ nix-env --version
nix-env (Nix) 1.12pre4523_3b81b26
```
### error message
```
[ 31%] Building CXX object server/scsynth/CMakeFiles/libscsynth.dir/__/__/common/SC_Reply.cpp.o
[ 31%] Building CXX object server/scsynth/CMakeFiles/libscsynth.dir/__/__/common/SC_Sem.cpp.o
[ 32%] Building CXX object server/scsynth/CMakeFiles/libscsynth.dir/__/__/common/SC_StandAloneInfo_Darwin.cpp.o
[ 32%] Building CXX object server/scsynth/CMakeFiles/libscsynth.dir/__/__/common/SC_StringBuffer.cpp.o
[ 32%] Building CXX object server/scsynth/CMakeFiles/libscsynth.dir/__/__/common/SC_StringParser.cpp.o
[ 32%] Building CXX object server/scsynth/CMakeFiles/libscsynth.dir/__/__/common/scsynthsend.cpp.o
[ 32%] Building CXX object server/scsynth/CMakeFiles/libscsynth.dir/__/__/common/sc_popen.cpp.o
[ 32%] Building C object server/scsynth/CMakeFiles/libscsynth.dir/__/__/external_libraries/TLSF-2.4.6/src/tlsf.c.o
[ 33%] Building CXX object server/scsynth/CMakeFiles/libscsynth.dir/SC_Jack.cpp.o
/tmp/nix-build-supercollider-3.6.6.drv-0/SuperCollider-Source/server/scsynth/SC_Jack.cpp: In member function 'bool SC_JackDriver::GraphOrderChanged()':
/tmp/nix-build-supercollider-3.6.6.drv-0/SuperCollider-Source/server/scsynth/SC_Jack.cpp:683:28: warning: 'jack_nframes_t jack_port_get_total_latency(jack_client_t*, jack_port_t*)' is deprecated (declared at /nix/store/l009qiysqg6gdvizhl37h0d1p2qrbzma-libjack2-1.9.10/include/jack/jack.h:1223) [-Wdeprecated-declarations]
   jack_nframes_t portLat = jack_port_get_total_latency(mClient, outputs->mPorts[i]);
                            ^
/tmp/nix-build-supercollider-3.6.6.drv-0/SuperCollider-Source/server/scsynth/SC_Jack.cpp:683:83: warning: 'jack_nframes_t jack_port_get_total_latency(jack_client_t*, jack_port_t*)' is deprecated (declared at /nix/store/l009qiysqg6gdvizhl37h0d1p2qrbzma-libjack2-1.9.10/include/jack/jack.h:1223) [-Wdeprecated-declarations]
   jack_nframes_t portLat = jack_port_get_total_latency(mClient, outputs->mPorts[i]);
                                                                                   ^
[ 33%] Linking CXX static library libscsynth.a
[ 33%] Built target libscsynth
Scanning dependencies of target scsynth
[ 34%] Building CXX object server/scsynth/CMakeFiles/scsynth.dir/scsynth_main.cpp.o
[ 34%] Linking CXX executable scsynth
/nix/store/l009qiysqg6gdvizhl37h0d1p2qrbzma-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::c_str() const@GLIBCXX_3.4.21'
/nix/store/l009qiysqg6gdvizhl37h0d1p2qrbzma-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21'
/nix/store/l009qiysqg6gdvizhl37h0d1p2qrbzma-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21'
/nix/store/l009qiysqg6gdvizhl37h0d1p2qrbzma-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::size() const@GLIBCXX_3.4.21'
/nix/store/l009qiysqg6gdvizhl37h0d1p2qrbzma-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::append(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21'
/nix/store/l009qiysqg6gdvizhl37h0d1p2qrbzma-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@GLIBCXX_3.4.21'
/nix/store/l009qiysqg6gdvizhl37h0d1p2qrbzma-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string(char const*, std::allocator<char> const&)@GLIBCXX_3.4.21'
/nix/store/l009qiysqg6gdvizhl37h0d1p2qrbzma-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::~basic_string()@GLIBCXX_3.4.21'
collect2: error: ld returned 1 exit status
server/scsynth/CMakeFiles/scsynth.dir/build.make:101: recipe for target 'server/scsynth/scsynth' failed
make[2]: *** [server/scsynth/scsynth] Error 1
CMakeFiles/Makefile2:3331: recipe for target 'server/scsynth/CMakeFiles/scsynth.dir/all' failed
make[1]: *** [server/scsynth/CMakeFiles/scsynth.dir/all] Error 2
Makefile:160: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/r5j4p5sqd2bg0m9ha9qvnbkqa11jkbw5-supercollider-3.6.6.drv’ failed with exit code 2
error: build of ‘/nix/store/r5j4p5sqd2bg0m9ha9qvnbkqa11jkbw5-supercollider-3.6.6.drv’ failed

```
