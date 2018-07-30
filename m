From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.cheroot: fix build
Date: Mon, 30 Jul 2018 05:10:54 +0000
Message-ID: <44216.c408748623@nixpkgs.nixlore.dev>
In-Reply-To: <44216@nixpkgs.nixlore.dev>
References: <44216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44216#issuecomment-408748623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44216&attempt_id=ddbfda00-e628-434e-9115-f99b9ef63374)

Attempted: python2.pkgs.cheroot, python3.pkgs.cheroot

Partial log (click to expand)
```
XFAIL cheroot/test/test_conn.py::test_Chunked_Encoding
  Server does not correctly read trailers/ending of the previous HTTP request, thus the second request fails as the server tries to parse b'Content-Type: application/json\r\n' as a Request-Line. This results in HTTP status code 400, instead of 413Ref: https://github.com/cherrypy/cheroot/issues/69
XFAIL cheroot/test/test_conn.py::test_598
  Sometimes this test fails due to low timeout. Ref: https://github.com/cherrypy/cherrypy/issues/598
SKIP [1] cheroot/test/test__compat.py:40: This code path only appears in Python 2 version.
SKIP [1] cheroot/test/test_server.py:102: Abstract sockets don't work currently
SKIP [1] cheroot/test/test_server.py:129: Test HTTP client is not able to work through UNIX socket currently
=============== 54 passed, 3 skipped, 2 xfailed in 40.63 seconds ===============
/nix/store/lm1aygyg5yd23232cjkgpgp21rixjx4z-python2.7-cheroot-6.3.3
/nix/store/2rvlgm3ddf2dng25cdmb02k8flziwb3f-python3.6-cheroot-6.3.3
```
