From: "alciono" <alciono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reportpython3.7-cherrypy-18.3.0 build failure
Date: Fri, 10 Apr 2020 10:51:05 +0000
Message-ID: <84897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84897
X-GitHub-Login: alciono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


**cherrypy-18.3.0 fails to build**
Steps to reproduce the behavior:
1. nix-channel --update
2. nixos-rebuild switch

**Expecting a clean rebuild**

**Additional context**
...
XPASS cherrypy/test/test_caching.py::CacheTest::test_antistampede #1536
XPASS cherrypy/test/test_conn.py::LimitedRequestQueueTests::test_queue_full #1535
XPASS cherrypy/test/test_static.py::StaticTest::test_file_stream #1475
SKIPPED [1] /build/CherryPy-18.3.0/cherrypy/test/helper.py:328: skipped (not running HTTPS)...
SKIPPED [5] /build/CherryPy-18.3.0/cherrypy/test/test_session.py:411: memcached not available
SKIPPED [1] cherrypy/test/test_static.py:196: Windows only
= 1 failed, 286 passed, 7 skipped, 1 deselected, 3 xpassed, 1 warning in 135.78s (0:02:15) =
/build/CherryPy-18.3.0/cherrypy/process/wspbus.py:258: RuntimeWarning: The main thread is exiting, but the Bus is in the states.STARTED state; shutting it down automatically now. You must either call bus.block() after start(), or call bus.exit() before the main thread exits.
  'main thread exits.' % self.state, RuntimeWarning)
kBuild: Compiling RuntimeGuestR3Shared - /build/VirtualBox-6.1.4/src/VBox/Runtime/r3/posix/filelock-posix.cpp
kBuild: Compiling RuntimeGuestR3Shared - /build/VirtualBox-6.1.4/src/VBox/Runtime/r3/posix/ldrNative-posix.cpp
kBuild: Compiling RuntimeGuestR3Shared - /build/VirtualBox-6.1.4/src/VBox/Runtime/r3/posix/RTPathUserDocuments-posix.cpp
builder for '/nix/store/fwrh1p37p823s7v59v4jk3hn93ayzb16-python3.7-cherrypy-18.3.0.drv' failed with exit code 1
cannot build derivation '/nix/store/3p93cka8bfgr57yjhvr5zaij1zma3x2h-mnemosyne-2.7.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/71dax7a2ah6aksrk3wk9x1hsimzfg865-tribler-7.4.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aqh19w173161f9c86qjfp70mccqsa6s1-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xg9ff4z4kbf6nlmxsvablp8pm9sd9y1f-xsession-wrapper.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5fapgqqjglkpndaxslk1pdq3nfq8sh4l-nixos-system-bx26-20.09pre220217.39247f8d04c.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5fapgqqjglkpndaxslk1pdq3nfq8sh4l-nixos-system-bx26-20.09pre220217.39247f8d04c.drv' failed



**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.28, NixOS, 20.09pre218613.ae6bdcc5358 (Nightingale)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre220217.39247f8d04c"`
 - channels(k): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84897
