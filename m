From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mahotas: skip `test_moments.test_normalize` testcase
Date: Mon, 17 Sep 2018 18:06:25 +0000
Message-ID: <46793.c422114432@nixpkgs.nixlore.dev>
In-Reply-To: <46793@nixpkgs.nixlore.dev>
References: <46793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46793#issuecomment-422114432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46793&attempt_id=c6cd0581-fe83-49a2-8fa2-e97f2d301ca9)

Attempted: python27Packages.mahotas, python36Packages.mahotas

Partial log (click to expand)
```
imread.tests.test_png.test_asym ... ok
imread.tests.test_png.test_random ... ok
imread.tests.test_png.test_non_carray ... ok
imread.tests.test_png.test_binary ... ok
imread.tests.test_png.test_error ... terminate called after throwing an instance of 'CannotReadError'
  what():  Not a PNG file
/nix/store/pjq5v1xgljr4ygb1h1xfybdjydczcqiw-stdenv-linux/setup: line 1291:  1749 Aborted                 /nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3.6m nix_run_setup test
builder for '/nix/store/w81gv1slijijp030n691difsrkabq9yh-python3.6-python-imread-0.6.drv' failed with exit code 134
cannot build derivation '/nix/store/clz9lhfj7n3qwhf3csn42ip2z66aaii8-python3.6-mahotas-1.4.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/clz9lhfj7n3qwhf3csn42ip2z66aaii8-python3.6-mahotas-1.4.2.drv', '/nix/store/zj1l5d2gmsrxy63m66gfl66z97l3cs4z-python2.7-mahotas-1.4.2.drv' failed
```
