From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: supercollider does not build on unstable
Date: Sun, 29 May 2016 06:26:17 +0000
Message-ID: <15797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15797
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce

nix-shell -p supercollider
## Technical details

[anders@gurney:~]
$ nixos-version
16.09.git.ef7e753 (Flounder)
[anders@gurney:~]
$ nix-env --version
nix-env (Nix) 1.11.2
[anders@gurney:~]
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09.git.ef7e753M"
## Error message
```
...
[ 34%] Linking CXX executable scsynth
/nix/store/jdix6k80a74a4548m9rzxaq1llm64vs6-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::c_str() const@GLIBCXX_3.4.21'
/nix/store/jdix6k80a74a4548m9rzxaq1llm64vs6-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21'
/nix/store/jdix6k80a74a4548m9rzxaq1llm64vs6-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21'
/nix/store/jdix6k80a74a4548m9rzxaq1llm64vs6-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::size() const@GLIBCXX_3.4.21'
/nix/store/jdix6k80a74a4548m9rzxaq1llm64vs6-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::append(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21'
/nix/store/jdix6k80a74a4548m9rzxaq1llm64vs6-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@GLIBCXX_3.4.21'
/nix/store/jdix6k80a74a4548m9rzxaq1llm64vs6-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string(char const*, std::allocator<char> const&)@GLIBCXX_3.4.21'
/nix/store/jdix6k80a74a4548m9rzxaq1llm64vs6-libjack2-1.9.10/lib/libjack.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::~basic_string()@GLIBCXX_3.4.21'
collect2: error: ld returned 1 exit status
server/scsynth/CMakeFiles/scsynth.dir/build.make:101: recipe for target 'server/scsynth/scsynth' failed
make[2]: *** [server/scsynth/scsynth] Error 1
CMakeFiles/Makefile2:3331: recipe for target 'server/scsynth/CMakeFiles/scsynth.dir/all' failed
make[1]: *** [server/scsynth/CMakeFiles/scsynth.dir/all] Error 2
Makefile:160: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/a2hyjaz0nh2vzdnxn5938gkrjw63qc6f-supercollider-3.6.6.drv’ failed with exit code 2
error: build of ‘/nix/store/a2hyjaz0nh2vzdnxn5938gkrjw63qc6f-supercollider-3.6.6.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15797
