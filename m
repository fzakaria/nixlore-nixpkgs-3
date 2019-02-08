From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asyncssh: 1.14.0 -> 1.15.1
Date: Fri, 08 Feb 2019 19:30:15 +0000
Message-ID: <55417.c461918474@nixpkgs.nixlore.dev>
In-Reply-To: <55417@nixpkgs.nixlore.dev>
References: <55417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55417#issuecomment-461918474
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm I'm a bit confused: I didn't get any `FileNotFoundError` and most of the tests break with the following errors:
> 
> ```
> ======================================================================
> ERROR: test_attach_lock_failure (tests.test_x11._TestX11)
> Test X11 listener attach when Xauthority can't be locked
> ----------------------------------------------------------------------
> Traceback (most recent call last):
>   File "/nix/store/ydk0mfpvn9smcmn72wc9i20slv1d2b79-python3-3.7.2/lib/python3.7/unittest/mock.py", line 1195, in patched
>     return func(*args, **keywargs)
>   File "/build/asyncssh-1.15.1/tests/util.py", line 77, in async_wrapper
>     return self.loop.run_until_complete(wrapped_func)
>   File "/nix/store/ydk0mfpvn9smcmn72wc9i20slv1d2b79-python3-3.7.2/lib/python3.7/asyncio/base_events.py", line 584, in run_until_complete
>     return future.result()
>   File "/build/asyncssh-1.15.1/tests/test_x11.py", line 623, in test_attach_lock_failure
>     yield from self._check_x11('connect l', exc=asyncssh.ChannelOpenError)
>   File "/build/asyncssh-1.15.1/tests/test_x11.py", line 340, in _check_x11
>     with (yield from self.connect()) as conn:
>   File "/build/asyncssh-1.15.1/asyncssh/misc.py", line 179, in __iter__
>     return (yield from self._coro)
>   File "/build/asyncssh-1.15.1/tests/server.py", line 305, in connect
>     conn, _ = yield from self.create_connection(None, **kwargs)
>   File "/build/asyncssh-1.15.1/tests/server.py", line 299, in create_connection
>     **kwargs))
>   File "/build/asyncssh-1.15.1/asyncssh/connection.py", line 5110, in create_connection
>     yield from auth_waiter
>   File "/build/asyncssh-1.15.1/asyncssh/connection.py", line 627, in data_received
>     while self._inpbuf and self._recv_handler():
>   File "/build/asyncssh-1.15.1/asyncssh/connection.py", line 847, in _recv_packet
>     processed = handler.process_packet(pkttype, seq, packet)
>   File "/build/asyncssh-1.15.1/asyncssh/packet.py", line 215, in process_packet
>     self._packet_handlers[pkttype](self, pkttype, pktid, packet)
>   File "/build/asyncssh-1.15.1/asyncssh/connection.py", line 1414, in _process_kexinit
>     self._kex = get_kex(self, kex_alg)
>   File "/build/asyncssh-1.15.1/asyncssh/kex.py", line 122, in get_kex
>     return handler(alg, conn, hash_alg, *args)
>   File "/build/asyncssh-1.15.1/asyncssh/kex_ecdh.py", line 47, in __init__
>     self._priv = ecdh_class(*args)
>   File "/build/asyncssh-1.15.1/asyncssh/crypto/curve25519.py", line 31, in __init__
>     self._priv_key = x25519.X25519PrivateKey.generate()
>   File "/nix/store/zp061rvpg2faa81k1rnflxmm1d1li4zi-python3.7-cryptography-2.3.1/lib/python3.7/site-packages/cryptography/hazmat/primitives/asymmetric/x25519.py", line 39, in generate
>     _Reasons.UNSUPPORTED_EXCHANGE_ALGORITHM
> cryptography.exceptions.UnsupportedAlgorithm: X25519 is not supported by this version of OpenSSL.
> ```
> 
> Built with Nix 2.1.3 and sandboxing enabled.

Ahh I see those now, I was also seeing the file not found errors from ofborg's build logs, https://logs.nix.ci/?key=nixos/nixpkgs.55417&attempt_id=9c2849a4-67cf-418f-a629-5f84330d3829

Also see them when I run the tests locally.

As for the `cryptography` exceptions, I think I might find something in docs, or the changelog to investigate.
