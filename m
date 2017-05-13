From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qt5.qtbase` build failure on darwin
Date: Sat, 13 May 2017 17:28:24 +0000
Message-ID: <25723.c301262374@nixpkgs.nixlore.dev>
In-Reply-To: <25723@nixpkgs.nixlore.dev>
References: <25723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25723#issuecomment-301262374
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think i found the error. We compile with two different STL libraries on our include search paths.
1. First we include `/nix/store/fhzn73xw9azi28zrpkk59y0qw0mbsdf9-MacOS_SDK-10.10/include` which is the GNU libstdc++ v4.2.1. Afaik, this is the old libstdc++ from the pre-llvm-time of darwin and that is a time before C++11. Thus, the old buggy cheater-way piggy-packing on the system c-library for stuff like stdlib, math, stdio (See my link for an deeper explanation to the article of John Wakely above).

2. Second we include `/nix/store/m2yr2w7fpwhcf912lbkz5dgg6rbszs9b-libc++-4.0.0/include/c++/v1` which is the one of our stdenv and for sure the C++11 compatible one, which QT expects for C++11 builds. (Afaik, we could get a c++11 build with qt and a newer GNU libstdc++, too, but let's stick with the llvm one of our stdenv).

Our current search path order:
```
 -isystem
  /nix/store/fhzn73xw9azi28zrpkk59y0qw0mbsdf9-MacOS_SDK-10.10/include
  -F/nix/store/fhzn73xw9azi28zrpkk59y0qw0mbsdf9-MacOS_SDK-10.10/Library/Frameworks
  -isystem
  /nix/store/szr4ngmviqlbk40aphlgdf1lwrppq41j-libiconv-osx-10.11.6/include
  -DNIXPKGS_QPA_PLATFORM_PLUGIN_PATH="/nix/store/22a7g9kj4l30g1vq3m002gacxcfl1yhm-qtbase-5.8.0/lib/qt5/plugins"
  -isystem
  /nix/store/m2yr2w7fpwhcf912lbkz5dgg6rbszs9b-libc++-4.0.0/include/c++/v1
```

The question is:
Do we fix this by setting the libc++ first and the macos-sdk-libstdc++ second in the include search paths in our compiler wrapper or should we fix this per package? (cc: @copumpkin)
