From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.uvloop: build failure
Date: Mon, 26 Aug 2019 12:22:44 +0000
Message-ID: <67492.c524838823@nixpkgs.nixlore.dev>
In-Reply-To: <67492@nixpkgs.nixlore.dev>
References: <67492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67492#issuecomment-524838823
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any idea what could have changed @costrouc ?

Some more traceback:
```
======================================================================
ERROR: test_flush_before_shutdown (test_tcp.Test_UV_TCPSSL)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/uvloop-0.12.2/tests/test_tcp.py", line 2568, in test_flush_before_shutdown
    self.loop.run_until_complete(client(srv.addr))
  File "uvloop/loop.pyx", line 1451, in uvloop.loop.Loop.run_until_complete
    return future.result()
  File "/build/uvloop-0.12.2/tests/test_tcp.py", line 2552, in client
    data = await reader.readexactly(4)
  File "/nix/store/yglc8kgzmdaskyngv90y1mw96fl00pjy-python3-3.7.4/lib/python3.7/asyncio/streams.py", line 677, in readexactly
    raise IncompleteReadError(incomplete, n)
asyncio.streams.IncompleteReadError: 0 bytes read on a total of 4 expected bytes

======================================================================
ERROR: test_renegotiation (test_tcp.Test_UV_TCPSSL)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/uvloop-0.12.2/tests/test_tcp.py", line 2234, in test_renegotiation
    run(client)
  File "/build/uvloop-0.12.2/tests/test_tcp.py", line 2229, in run
    asyncio.gather(*tasks, loop=self.loop))
  File "uvloop/loop.pyx", line 1449, in uvloop.loop.Loop.run_until_complete
    raise RuntimeError('Event loop stopped before Future completed.')
RuntimeError: Event loop stopped before Future completed.

----------------------------------------------------------------------
Ran 477 tests in 85.679s
```
