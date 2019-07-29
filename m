From: "cdyson37" <cdyson37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: C.UTF-8 locales
Date: Mon, 29 Jul 2019 10:21:51 +0000
Message-ID: <54485.c515935462@nixpkgs.nixlore.dev>
In-Reply-To: <54485@nixpkgs.nixlore.dev>
References: <54485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54485#issuecomment-515935462
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case (at least) you'd have to wrap every program that used `boost::filesystem::unique_path` (it may well be a bug in that library). Here's an example:

`default.nix`:
```
with import <nixpkgs> {};
buildEnv {
  name = "myenv";
  paths = [gcc boost];
  extraOutputsToInstall = ["dev"];
}
```
`test_unique_path.cpp`:
```c++
#include <boost/filesystem.hpp>

int main ()
{
  boost::filesystem::unique_path ("/somewhere"); // does not need to exist
}
```
Then
```
$ nix-build
$ result/bin/g++ test_unique_path.cpp -o test_unique_path -I result/include -Wl,-rpath,result/lib -Lresult/lib -lboost_filesystem -lboost_system
$ echo $LANG
en_GB.UTF-8
$ ./test_unique_path 
terminate called after throwing an instance of 'std::runtime_error'
  what():  locale::facet::_S_create_c_locale name not valid
Aborted (core dumped)
```
Note that unsetting `LANG` leads the program to complete successfully.

Backtrace:
```
#0  0x00007ffff78f7be0 in raise () from /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6
#1  0x00007ffff78f8dc1 in abort () from /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6
#2  0x00007ffff7ebdf75 in __gnu_cxx::__verbose_terminate_handler() () from /nix/store/hlnxw4k6931bachvg5sv0cyaissimswb-gcc-7.4.0-lib/lib/libstdc++.so.6
#3  0x00007ffff7ebbd66 in ?? () from /nix/store/hlnxw4k6931bachvg5sv0cyaissimswb-gcc-7.4.0-lib/lib/libstdc++.so.6
#4  0x00007ffff7ebbdb1 in std::terminate() () from /nix/store/hlnxw4k6931bachvg5sv0cyaissimswb-gcc-7.4.0-lib/lib/libstdc++.so.6
#5  0x00007ffff7ebbff3 in __cxa_throw () from /nix/store/hlnxw4k6931bachvg5sv0cyaissimswb-gcc-7.4.0-lib/lib/libstdc++.so.6
#6  0x00007ffff7ee497f in std::__throw_runtime_error(char const*) () from /nix/store/hlnxw4k6931bachvg5sv0cyaissimswb-gcc-7.4.0-lib/lib/libstdc++.so.6
#7  0x00007ffff7ede0a4 in std::locale::facet::_S_create_c_locale(__locale_struct*&, char const*, __locale_struct*) ()
   from /nix/store/hlnxw4k6931bachvg5sv0cyaissimswb-gcc-7.4.0-lib/lib/libstdc++.so.6
#8  0x00007ffff7ecfa59 in std::locale::_Impl::_Impl(char const*, unsigned long) () from /nix/store/hlnxw4k6931bachvg5sv0cyaissimswb-gcc-7.4.0-lib/lib/libstdc++.so.6
#9  0x00007ffff7ed07a2 in std::locale::locale(char const*) () from /nix/store/hlnxw4k6931bachvg5sv0cyaissimswb-gcc-7.4.0-lib/lib/libstdc++.so.6
#10 0x00007ffff7fca233 in boost::filesystem::path::codecvt() () from result/lib/libboost_filesystem.so.1.67.0
#11 0x00007ffff7fcad35 in boost::filesystem::detail::unique_path(boost::filesystem::path const&, boost::system::error_code*) ()
   from result/lib/libboost_filesystem.so.1.67.0
#12 0x0000000000402c11 in boost::filesystem::unique_path(boost::filesystem::path const&) ()
#13 0x0000000000402294 in main ()
```
It's a bit worrying that setting `LANG` can change a function like that so like I say it may be a bug in the library.
