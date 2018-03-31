From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Machine.pm: tweak to look for graphical target in waitForX
Date: Sat, 31 Mar 2018 08:46:44 +0000
Message-ID: <38174.c377677554@nixpkgs.nixlore.dev>
In-Reply-To: <38174@nixpkgs.nixlore.dev>
References: <38174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38174#issuecomment-377677554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38174&attempt_id=9697f86a-aefa-4faa-ad05-850f0fb78fc4)

Attempted: tests.sddm, tests.slim, tests.systemd

Partial log (click to expand)
```
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lj04rld3qbxnkfpnskcs1dd2wdfwhin2-nixos-test-driver/lib  /nix/store/lj04rld3qbxnkfpnskcs1dd2wdfwhin2-nixos-test-driver/bin
patching script interpreter paths in /nix/store/lj04rld3qbxnkfpnskcs1dd2wdfwhin2-nixos-test-driver
/nix/store/lj04rld3qbxnkfpnskcs1dd2wdfwhin2-nixos-test-driver/bin/.nixos-test-driver-wrapped: interpreter directive changed from " /somewhere/perl -w" to "/nix/store/3qhzffjvl8gbiabikiqdnz4jhh9v84nz-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/lj04rld3qbxnkfpnskcs1dd2wdfwhin2-nixos-test-driver...
cannot build derivation '/nix/store/8pkx1sy7bb2nf1klsqvqnwc61kq3xxs6-nixos-test-driver-slim.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fmmn1b9y8c83v3d92n9x2j0pj7j8vgwy-nixos-test-driver-systemd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qy7nrc2a10bhfmmdab63392p25dv8cwc-vm-test-run-slim.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w28hzbnkf6jrqj85fm0zbc1rhfmzvkbs-vm-test-run-systemd.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qy7nrc2a10bhfmmdab63392p25dv8cwc-vm-test-run-slim.drv', '/nix/store/w28hzbnkf6jrqj85fm0zbc1rhfmzvkbs-vm-test-run-systemd.drv' failed
```
