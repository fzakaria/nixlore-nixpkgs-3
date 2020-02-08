From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vvvvvv: init at 2.3-git-2020-11-22
Date: Sat, 08 Feb 2020 13:47:00 +0000
Message-ID: <79068.c583738049@nixpkgs.nixlore.dev>
In-Reply-To: <79068@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068#issuecomment-583738049
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the backtrace when compiled with `dontStrip`.
```
#0  0x00000000005947a4 in split(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char, std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > >&) ()
#1  0x0000000000594cf7 in split(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char) ()
#2  0x000000000058e037 in towerclass::fillcontents(std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > >&) ()
#3  0x000000000058e204 in towerclass::loadmap() ()
#4  0x000000000059250a in towerclass::towerclass() ()
#5  0x00000000004cf160 in mapclass::mapclass() ()
#6  0x00000000004554e7 in _GLOBAL__sub_I_main.cpp ()
#7  0x00000000005c5ebd in __libc_csu_init ()
#8  0x00007ffff76ffb1d in __libc_start_main () from /nix/store/aag9d1y4wcddzzrpfmfp9lcmc7skd7jk-glibc-2.27/lib/libc.so.6
#9  0x00000000004555ba in _start () at ../sysdeps/x86_64/start.S:120
```
Does that help?
