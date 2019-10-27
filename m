From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging-next] pythonPackages fixes
Date: Sun, 27 Oct 2019 17:30:11 +0000
Message-ID: <72105.r307585173@nixpkgs.nixlore.dev>
In-Reply-To: <72105@nixpkgs.nixlore.dev>
References: <72105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72105#pullrequestreview-307585173
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Pyro4 build fails with the following for me:
``` python
$ nix-shell -I nixpkgs=. -p python3Packages.Pyro4

...
...
...

=================================== FAILURES ===================================
__________________________ TestSSL.testContextAndSock __________________________

self = <PyroTests.test_socket.TestSSL testMethod=testContextAndSock>

    def testContextAndSock(self):
        cert_dir = "../../certs"
        if not os.path.isdir(cert_dir):
            cert_dir = "../certs"
            if not os.path.isdir(cert_dir):
>               self.fail("cannot locate test certs directory")
E               AssertionError: cannot locate test certs directory

tests/PyroTests/test_socket.py:568: AssertionError
=============================== warnings summary ===============================
tests/PyroTests/test_socket.py:375
  /build/Pyro4-4.75/tests/PyroTests/test_socket.py:375: PytestCollectionWarning: cannot collect test class 'TestDaemon' because it has a __init__ constructor (from: tests/PyroTests/test_socket.py)
    class TestDaemon(Daemon):

-- Docs: https://docs.pytest.org/en/latest/warnings.html
= 1 failed, 602 passed, 20 skipped, 6 deselected, 1 warnings in 77.65s (0:01:17) =
```
