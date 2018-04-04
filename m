From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lib: Fix #30902 on 18.03
Date: Wed, 04 Apr 2018 19:53:01 +0000
Message-ID: <37337.c378724462@nixpkgs.nixlore.dev>
In-Reply-To: <37337@nixpkgs.nixlore.dev>
References: <37337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37337#issuecomment-378724462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37337&attempt_id=1cca2fca-ce7d-4156-b236-6104f57076a0)

Attempted: ceph, dvdisaster, libatomic_ops, nethack, pond, stdenv

The following builds were skipped because they don't evaluate on aarch64-linux: pharo, robo3t

Partial log (click to expand)
```
SKIP [1] cherrypy/test/test_static.py:192: Windows only
SKIP [1] /build/CherryPy-14.0.0/cherrypy/test/helper.py:330: memcached not reachable
SKIP [1] /build/CherryPy-14.0.0/cherrypy/test/test_static.py:31: File system encoding (ANSI_X3.4-1968) cannot support unicode filenames
SKIP [1] /build/CherryPy-14.0.0/cherrypy/test/helper.py:330: skipped (not running HTTPS)...
SKIP [2] /build/CherryPy-14.0.0/cherrypy/test/helper.py:330: skipped (Python 3 only)
======== 285 passed, 6 skipped, 1 xfailed, 4 xpassed in 173.50 seconds =========
building '/nix/store/s0hjivjcmi5g2mr2q8j4yh9y57fsry2r-python-2.7.14-env.drv'...
created 906 symlinks in user environment
cannot build derivation '/nix/store/a2yjl5n01jdp1zk5q6k0gbn04syzkv7d-ceph-12.2.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/a2yjl5n01jdp1zk5q6k0gbn04syzkv7d-ceph-12.2.2.drv', '/nix/store/xjvg06kri5zwxsijs4zi4ncbk5k4dfa6-pond-20150830-bce6e0d.drv' failed
```
