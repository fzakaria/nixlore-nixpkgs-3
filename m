From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yices: fix symlink created to match version
Date: Fri, 13 Jul 2018 00:28:39 +0000
Message-ID: <43445.c404690164@nixpkgs.nixlore.dev>
In-Reply-To: <43445@nixpkgs.nixlore.dev>
References: <43445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43445#issuecomment-404690164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43445&attempt_id=c5204e21-1e84-470b-9923-f40aeebd967c)

Attempted: yices

Partial log (click to expand)
```
/nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c -m 664 build/x86_64-apple-darwin16.3.0-release/dist/include/* /nix/store/3046l7cfpas5373xnis3018ph48z2is8-yices-2.6.0/include
/nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c build/x86_64-apple-darwin16.3.0-release/dist/bin/* /nix/store/3046l7cfpas5373xnis3018ph48z2is8-yices-2.6.0/bin
/nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c build/x86_64-apple-darwin16.3.0-release/dist/lib/* /nix/store/3046l7cfpas5373xnis3018ph48z2is8-yices-2.6.0/lib
(cd /nix/store/3046l7cfpas5373xnis3018ph48z2is8-yices-2.6.0/lib && ln -s -f libyices.2.dylib libyices.dylib)
make[1]: Leaving directory '/private/tmp/nix-build-yices-2.6.0.drv-0/yices2-Yices-2.6.0'
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3046l7cfpas5373xnis3018ph48z2is8-yices-2.6.0/lib  /nix/store/3046l7cfpas5373xnis3018ph48z2is8-yices-2.6.0/bin
patching script interpreter paths in /nix/store/3046l7cfpas5373xnis3018ph48z2is8-yices-2.6.0
/nix/store/3046l7cfpas5373xnis3018ph48z2is8-yices-2.6.0
```
