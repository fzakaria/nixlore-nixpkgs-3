From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.cheroot: fix build
Date: Mon, 30 Jul 2018 05:10:49 +0000
Message-ID: <44216.c408748613@nixpkgs.nixlore.dev>
In-Reply-To: <44216@nixpkgs.nixlore.dev>
References: <44216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44216#issuecomment-408748613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44216&attempt_id=7275dd3d-0fca-47fa-8f13-b88500915fa7)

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
=============== 54 passed, 3 skipped, 2 xfailed in 40.52 seconds ===============
/nix/store/9lxnmghss2ni5x61h43rfv4fggilj86l-python2.7-cheroot-6.3.3
/nix/store/65yfq4363v295w1lf5xpmynar76i05xn-python3.6-cheroot-6.3.3
```
