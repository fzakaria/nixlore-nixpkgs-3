From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-{5,6}: unconditionally set triples
Date: Sat, 23 Jun 2018 23:43:13 +0000
Message-ID: <42454.c399717816@nixpkgs.nixlore.dev>
In-Reply-To: <42454@nixpkgs.nixlore.dev>
References: <42454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42454#issuecomment-399717816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42454&attempt_id=a01531be-8d7a-4362-a0c7-abec1ba26c6d)

Attempted: tests.cc-wrapper-clang-6, tests.cc-wrapper-libcxx-6

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ygx5qy4z8y85ccq68aizjkqn31hpiazg-libc++-6.0.0
shrinking /nix/store/ygx5qy4z8y85ccq68aizjkqn31hpiazg-libc++-6.0.0/lib/libc++.so.1.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ygx5qy4z8y85ccq68aizjkqn31hpiazg-libc++-6.0.0/lib
patching script interpreter paths in /nix/store/ygx5qy4z8y85ccq68aizjkqn31hpiazg-libc++-6.0.0
checking for references to /build in /nix/store/ygx5qy4z8y85ccq68aizjkqn31hpiazg-libc++-6.0.0...
cannot build derivation '/nix/store/8sgi1f29sx3gb3awrrfsz59fv0q2ai1z-clang-wrapper-6.0.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/wc26rg59jqqyzl3p4xrk0aq1jfw2hlxi-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sd82d14lv2sbdcwq8bngx45ia5xa3b8j-cc-wrapper-test.drv': 1 dependencies couldn't be built
error: build of '/nix/store/naddhrh3ybn5lfz3xnkfd977axrmik4c-cc-wrapper-test.drv', '/nix/store/sd82d14lv2sbdcwq8bngx45ia5xa3b8j-cc-wrapper-test.drv' failed
```
