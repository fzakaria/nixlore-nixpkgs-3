From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.8.25 -> 1.8.25p1 (bugfix for systems w/o ppoll)
Date: Sun, 16 Sep 2018 01:47:37 +0000
Message-ID: <46682.c421670022@nixpkgs.nixlore.dev>
In-Reply-To: <46682@nixpkgs.nixlore.dev>
References: <46682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46682#issuecomment-421670022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46682&attempt_id=7dda3084-2fa8-4511-b076-30c9b2ae2d77)

Attempted: tests.sudo

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ca50a1vh74simin2gjj5q8z2v3sg9ai9-nixos-test-driver
strip is /nix/store/671cv9iar3sh3icjq4vhi9msk4hp2x0z-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ca50a1vh74simin2gjj5q8z2v3sg9ai9-nixos-test-driver/lib  /nix/store/ca50a1vh74simin2gjj5q8z2v3sg9ai9-nixos-test-driver/bin
patching script interpreter paths in /nix/store/ca50a1vh74simin2gjj5q8z2v3sg9ai9-nixos-test-driver
/nix/store/ca50a1vh74simin2gjj5q8z2v3sg9ai9-nixos-test-driver/bin/.nixos-test-driver-wrapped: interpreter directive changed from " /somewhere/perl -w" to "/nix/store/my23gm31ljg4y3ipaz31v2zw277r36pc-perl-5.28.0/bin/perl -w"
checking for references to /build in /nix/store/ca50a1vh74simin2gjj5q8z2v3sg9ai9-nixos-test-driver...
cannot build derivation '/nix/store/867vwr39icbdxkzpxzx7v0w5sq68y3n2-nixos-test-driver-sudo.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qmvywaqw951fx935bd148wbgsxjf7lx3-vm-test-run-sudo.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qmvywaqw951fx935bd148wbgsxjf7lx3-vm-test-run-sudo.drv' failed
```
