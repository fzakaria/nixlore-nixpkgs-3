From: "gsauthof" <gsauthof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang can't find C++ header files
Date: Wed, 24 Jan 2018 22:02:18 +0000
Message-ID: <30670.c360288678@nixpkgs.nixlore.dev>
In-Reply-To: <30670@nixpkgs.nixlore.dev>
References: <30670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30670#issuecomment-360288678
X-GitHub-Login: gsauthof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the issue with a newer clang and a small test program that includes iostream:

    $ nix-env -i clang-wrapper-5.0.1
    $ clang++ test.cc -g -Wall
    test.cc:2:10: fatal error: 'iostream' file not found
    #include <iostream>
             ^~~~~~~~~~
    1 error generated.

With current GCC it works as expected:

    $ nix-env -i gcc-wrapper-7.2.0
    $ g++ test.cc -g -Wall
    $ echo $?
    0
