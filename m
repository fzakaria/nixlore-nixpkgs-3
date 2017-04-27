From: "Azulinho" <Azulinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: update to 1.1.1
Date: Thu, 27 Apr 2017 09:38:22 +0000
Message-ID: <25258.c297665250@nixpkgs.nixlore.dev>
In-Reply-To: <25258@nixpkgs.nixlore.dev>
References: <25258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25258#issuecomment-297665250
X-GitHub-Login: Azulinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bit of a dodgy travis.ci error,
not sure if its related to ipv6 support on travis.ci...
```
======================================================================
ERROR: test suite for <class 'test.with_dummyserver.test_https.TestHTTPS_IPv6Addr'>
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/ina0cwa0sq5yadpwqi7m5bl8g66vblpq-python2.7-nose-1.3.7/lib/python2.7/site-packages/nose/suite.py", line 209, in run
    self.setUp()
  File "/nix/store/ina0cwa0sq5yadpwqi7m5bl8g66vblpq-python2.7-nose-1.3.7/lib/python2.7/site-packages/nose/suite.py", line 292, in setUp
    self.setupContext(ancestor)
  File "/nix/store/ina0cwa0sq5yadpwqi7m5bl8g66vblpq-python2.7-nose-1.3.7/lib/python2.7/site-packages/nose/suite.py", line 315, in setupContext
    try_run(context, names)
  File "/nix/store/ina0cwa0sq5yadpwqi7m5bl8g66vblpq-python2.7-nose-1.3.7/lib/python2.7/site-packages/nose/util.py", line 471, in try_run
    return func()
  File "/run/user/1000/nix-build-python2.7-urllib3-1.20.drv-0/urllib3-1.20/dummyserver/testcase.py", line 144, in setUpClass
    super(IPV6HTTPSDummyServerTestCase, cls).setUpClass()
  File "/run/user/1000/nix-build-python2.7-urllib3-1.20.drv-0/urllib3-1.20/dummyserver/testcase.py", line 123, in setUpClass
    cls._start_server()
  File "/run/user/1000/nix-build-python2.7-urllib3-1.20.drv-0/urllib3-1.20/dummyserver/testcase.py", line 112, in _start_server
    cls.scheme, cls.host)
  File "/run/user/1000/nix-build-python2.7-urllib3-1.20.drv-0/urllib3-1.20/dummyserver/server.py", line 221, in run_tornado_app
    sockets = bind_sockets(None, address=host)
  File "/run/user/1000/nix-build-python2.7-urllib3-1.20.drv-0/urllib3-1.20/dummyserver/server.py", line 175, in bind_sockets
    socket.SOCK_STREAM, 0, flags)):
gaierror: [Errno -9] Address family for hostname not supported
-------------------- >> begin captured logging << --------------------
tornado.access: INFO: 200 GET / (127.0.0.1) 4.36ms
--------------------- >> end captured logging << ---------------------
======================================================================
ERROR: test suite for <class 'test.with_dummyserver.test_proxy_poolmanager.TestIPv6HTTPProxyManager'>```
