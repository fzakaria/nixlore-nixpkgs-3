From: "stephane-rolland" <stephane-rolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang can't find C++ header files
Date: Mon, 28 May 2018 13:54:07 +0000
Message-ID: <30670.c392533438@nixpkgs.nixlore.dev>
In-Reply-To: <30670@nixpkgs.nixlore.dev>
References: <30670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30670#issuecomment-392533438
X-GitHub-Login: stephane-rolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. I understand the problem should be fixed somewhere as @LnL7 said. However I still have the same issue. I'm using version 17.09.

I launch nix-shell with command:
`$nix-shell -p llvmPackages.libcxxClang llvmPackages.libcxxStdenv clang_5
`
I have tried to compile a test main.cpp file
`#include <iostream>
int main(){ cout << "test";}
`
with the clang commands:
`
clang++ -Wall -pedantic -std=libc++ -c main.cpp
`
I get the following error
> error: invalid value 'libc++' in '-std=libc++'

I have tried with -std=libcxx and get the same error, but with invalid value libcxx

On the contrary if I use -std=C++14 or -std=C++11, I get a different error:
> fatal error: iostream file not found

What do you recommend ? That I change from version 17.09, or am I missing something ?
