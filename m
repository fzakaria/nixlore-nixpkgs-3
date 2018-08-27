From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: 0.25.1 -> 0.26.0
Date: Mon, 27 Aug 2018 18:26:56 +0000
Message-ID: <45675.c416321602@nixpkgs.nixlore.dev>
In-Reply-To: <45675@nixpkgs.nixlore.dev>
References: <45675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45675#issuecomment-416321602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45675&attempt_id=a892cf4b-0dee-4013-8581-c1e20aa545eb)

Attempted: crystal

Partial log (click to expand)
```
clang -fPIC    -c -o src/ext/sigfault.o src/ext/sigfault.c
ar -rcs src/ext/libcrystal.a src/ext/sigfault.o
./bin/crystal build --no-debug --release  -o .build/crystal src/compiler/crystal.cr -D without_openssl -D without_zlib
./bin/crystal docs -b https://crystal-lang.org/api/latest src/docs_main.cr
Using compiled compiler at `.build/crystal'
installing
post-installation fixup
gzipping man pages under /nix/store/k80466m3cz03hddxhrrrphyfw9jk667c-crystal-0.26.0/share/man/
patching script interpreter paths in /nix/store/k80466m3cz03hddxhrrrphyfw9jk667c-crystal-0.26.0
/nix/store/k80466m3cz03hddxhrrrphyfw9jk667c-crystal-0.26.0
```
