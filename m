From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icewm: rename strlcat/strlcpy to avoid conflicts, patch to fix w/musl
Date: Sat, 31 Mar 2018 08:46:40 +0000
Message-ID: <38176.c377677550@nixpkgs.nixlore.dev>
In-Reply-To: <38176@nixpkgs.nixlore.dev>
References: <38176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38176#issuecomment-377677550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38176&attempt_id=e0fac675-df7e-41f9-8da5-88f578c6a7b6)

Attempted: tests.sddm, tests.slim

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3qgj84zdssif2xdy1afrmsdslgy356jk-nixos-test-driver
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3qgj84zdssif2xdy1afrmsdslgy356jk-nixos-test-driver/lib  /nix/store/3qgj84zdssif2xdy1afrmsdslgy356jk-nixos-test-driver/bin
patching script interpreter paths in /nix/store/3qgj84zdssif2xdy1afrmsdslgy356jk-nixos-test-driver
/nix/store/3qgj84zdssif2xdy1afrmsdslgy356jk-nixos-test-driver/bin/.nixos-test-driver-wrapped: interpreter directive changed from " /somewhere/perl -w" to "/nix/store/3qhzffjvl8gbiabikiqdnz4jhh9v84nz-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/3qgj84zdssif2xdy1afrmsdslgy356jk-nixos-test-driver...
cannot build derivation '/nix/store/w709brx8shir20rclvfs6rnygzi5kl3i-nixos-test-driver-slim.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4ybwxp5afivxx7z051cn39xnsdx88q6f-vm-test-run-slim.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4ybwxp5afivxx7z051cn39xnsdx88q6f-vm-test-run-slim.drv' failed
```
