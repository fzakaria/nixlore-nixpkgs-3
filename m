From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haproxy: Cleaning up and enable LUA and PCRE
Date: Wed, 15 Mar 2017 19:14:44 +0000
Message-ID: <23901.c286849607@nixpkgs.nixlore.dev>
In-Reply-To: <23901@nixpkgs.nixlore.dev>
References: <23901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23901#issuecomment-286849607
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[According to the Makefile](https://github.com/haproxy/haproxy/blob/master/Makefile#L306) there is a dedicated TARGET for Darwin which implies USE_KQUEUE.
And for the Lua lib, it seems it can't be found because it's named _liblua.dylib_ and `make` is looking for _liblua.so_

This should do the trick but I'm not a Darwin user so I can't test it :
```Nix
makeFlags = [
    "PREFIX=\${out}"
    "TARGET=${if stdenv.isSunOS then "solaris" else if stdenv.isLinux then "linux2628" else if stdenv.isDarwin then "osx" else "generic"}"
  ];
  buildFlags = [
    "USE_LUA=yes"
    "LUA_LIB=${pkgs.lua5_3}/lib"
    "LUA_INC=${pkgs.lua5_3}/include"
    "USE_PCRE=yes"
    "USE_PCRE_JIT=yes"
    "USE_OPENSSL=yes"
    "USE_ZLIB=yes"
    (stdenv.lib.optionalString stdenv.isDarwin "CC=cc LUA_LIB_NAME=liblua.dylib")
];
```
