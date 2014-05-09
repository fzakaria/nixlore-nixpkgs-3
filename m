From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: old libstdc++ on 10.6 hydra vs new libc++ on 10.9+ machines in the toolchain wreaking havoc
Date: Fri, 09 May 2014 22:02:20 +0000
Message-ID: <2593.c42718638@nixpkgs.nixlore.dev>
In-Reply-To: <2593@nixpkgs.nixlore.dev>
References: <2593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2593#issuecomment-42718638
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My further digging shows that since Darwin uses `stdenvNix` that uses native libc, which includes libstdc++. The original `libstdc++` was changes to `libc++` in newer Apple toolchains, which causes mismatches like i mentioned: `std::ostream&` vs `std::__1::basic_ostream<char, std::__1::char_traits<char> >&`. Due to the fact that hydra.nixos.org uses ancient toolchain and given that most Darwin Nix users are using newer ones, I suppose that more c++ stuff is going to fail in different weird ways if people with newer Macs will be using a binary cache.

There are some solutions to this that i can think of:
1. import libc++ to nixpkgs properly and implement the whole Darwin stdenv toolchain using nixpkgs without relying on the native toolchain (I know that @shlevy has been working on this when he had inspiration)
2. make Darwin `stdenvNix` aware of the newer toolchain so it doesn't let users install packages that use mismatching c++ stdlibs

I'm in favor of 2. because it seems to be way less work and may have a quick fix.
