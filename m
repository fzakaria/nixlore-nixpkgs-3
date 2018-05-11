From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pythonPackages.outcome, pythonPackages.trio
Date: Fri, 11 May 2018 17:00:30 +0000
Message-ID: <40191.c388423563@nixpkgs.nixlore.dev>
In-Reply-To: <40191@nixpkgs.nixlore.dev>
References: <40191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40191#issuecomment-388423563
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, with some changes and importing another test dependency, the tests for trio are mostly running. Just a few failing tests.

Now the obstacle is some apparent sandbox issue. It looks like maybe /etc/services isn't present in the sandbox? Can we suggest a workaround upstream?
```
running install tests
============================= test session starts ==============================
platform linux -- Python 3.6.5, pytest-3.5.0, py-1.5.3, pluggy-0.6.0
rootdir: /build/trio-0.4.0, inifile:
collected 427 items

trio/_core/tests/test_epoll.py .                                         [  0%]
trio/_core/tests/test_io.py ..................................           [  8%]
trio/_core/tests/test_ki.py ..........                                   [ 10%]
trio/_core/tests/test_local.py ...........                               [ 13%]
trio/_core/tests/test_multierror.py .........sss                         [ 15%]
trio/_core/tests/test_parking_lot.py ....                                [ 16%]
trio/_core/tests/test_result.py ......                                   [ 18%]
trio/_core/tests/test_run.py ........................................... [ 28%]
.................................                                        [ 36%]
trio/_core/tests/test_tutil.py .                                         [ 36%]
trio/_core/tests/test_unbounded_queue.py .....                           [ 37%]
trio/_core/tests/test_windows.py s                                       [ 37%]
trio/tests/test_abc.py .                                                 [ 37%]
trio/tests/test_deprecate.py ...........                                 [ 40%]
trio/tests/test_exports.py .                                             [ 40%]
trio/tests/test_file_io.py ................                              [ 44%]
trio/tests/test_highlevel_generic.py ..                                  [ 44%]
trio/tests/test_highlevel_open_tcp_listeners.py ........                 [ 46%]
trio/tests/test_highlevel_open_tcp_stream.py ...................         [ 51%]
trio/tests/test_highlevel_open_unix_stream.py ..                         [ 51%]
trio/tests/test_highlevel_serve_listeners.py ....                        [ 52%]
trio/tests/test_highlevel_socket.py ......                               [ 54%]
trio/tests/test_highlevel_ssl_helpers.py ..                              [ 54%]
trio/tests/test_path.py ............................                     [ 61%]
trio/tests/test_signals.py ...                                           [ 61%]
trio/tests/test_socket.py ...F...s......F......F....                     [ 67%]
trio/tests/test_ssl.py ............................                      [ 74%]
trio/tests/test_sync.py .................................                [ 82%]
trio/tests/test_testing.py ........................                      [ 87%]
trio/tests/test_threads.py .......................                       [ 93%]
trio/tests/test_timeouts.py ...                                          [ 93%]
trio/tests/test_util.py ..........................                       [100%]

=================================== FAILURES ===================================
_______________________________ test_getnameinfo _______________________________

    async def test_getnameinfo():
        # Trivial test:
        ni_numeric = stdlib_socket.NI_NUMERICHOST | stdlib_socket.NI_NUMERICSERV
        with assert_checkpoints():
            got = await tsocket.getnameinfo(("127.0.0.1", 1234), ni_numeric)
        assert got == ("127.0.0.1", "1234")

        # getnameinfo requires a numeric address as input:
        with assert_checkpoints():
            with pytest.raises(tsocket.gaierror):
                await tsocket.getnameinfo(("google.com", 80), 0)

        with assert_checkpoints():
            with pytest.raises(tsocket.gaierror):
                await tsocket.getnameinfo(("localhost", 80), 0)

        # Blocking call to get expected values:
>       host, service = stdlib_socket.getnameinfo(("127.0.0.1", 80), 0)
E       socket.gaierror: [Errno -3] Temporary failure in name resolution

trio/tests/test_socket.py:176: gaierror
___________________________ test_SocketType_resolve ____________________________

    async def test_SocketType_resolve():
        # For some reason the stdlib special-cases "" to pass NULL to getaddrinfo
        # They also error out on None, but whatever, None is much more consistent,
        # so we accept it too.
        for null in [None, ""]:
            sock4 = tsocket.socket(family=tsocket.AF_INET)
            got = await sock4._resolve_local_address((null, 80))
            assert got == ("0.0.0.0", 80)
            got = await sock4._resolve_remote_address((null, 80))
            assert got == ("127.0.0.1", 80)

            sock6 = tsocket.socket(family=tsocket.AF_INET6)
            got = await sock6._resolve_local_address((null, 80))
            assert got == ("::", 80, 0, 0)

            got = await sock6._resolve_remote_address((null, 80))
            assert got == ("::1", 80, 0, 0)

        # AI_PASSIVE only affects the wildcard address, so for everything else
        # _resolve_local_address and _resolve_remote_address should work the same:
        for res in ["_resolve_local_address", "_resolve_remote_address"]:

            async def s4res(*args):
                return await getattr(sock4, res)(*args)

            async def s6res(*args):
                return await getattr(sock6, res)(*args)

>           assert await s4res(("1.2.3.4", "http")) == ("1.2.3.4", 80)

trio/tests/test_socket.py:408:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
trio/tests/test_socket.py:403: in s4res
    return await getattr(sock4, res)(*args)
trio/_socket.py:556: in _resolve_local_address
    return await self._resolve_address(address, AI_PASSIVE)
trio/_socket.py:535: in _resolve_address
    self._sock.proto, flags
trio/_socket.py:248: in getaddrinfo
    cancellable=True
trio/_threads.py:399: in run_sync_in_worker_thread
    return await _core.wait_task_rescheduled(abort)
trio/_core/_traps.py:159: in wait_task_rescheduled
    return (await _async_yield(WaitTaskRescheduled(abort_func))).unwrap()
trio/_core/_result.py:119: in unwrap
    raise self.error
trio/_core/_result.py:33: in capture
    return Value(sync_fn(*args))
trio/_threads.py:361: in do_release_then_return_result
    return result.unwrap()
trio/_core/_result.py:119: in unwrap
    raise self.error
trio/_core/_result.py:33: in capture
    return Value(sync_fn(*args))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

host = b'1.2.3.4', port = 'http', family = <AddressFamily.AF_INET: 2>, type = 1
proto = 0, flags = <AddressInfo.AI_PASSIVE: 1>

    def getaddrinfo(host, port, family=0, type=0, proto=0, flags=0):
        """Resolve host and port into list of address info entries.

        Translate the host/port argument into a sequence of 5-tuples that contain
        all the necessary arguments for creating a socket connected to that service.
        host is a domain name, a string representation of an IPv4/v6 address or
        None. port is a string service name such as 'http', a numeric port number or
        None. By passing None as the value of host and port, you can pass NULL to
        the underlying C API.

        The family, type and proto arguments can be optionally specified in order to
        narrow the list of addresses returned. Passing zero as a value for each of
        these arguments selects the full range of results.
        """
        # We override this function since we want to translate the numeric family
        # and socket type values to enum constants.
        addrlist = []
>       for res in _socket.getaddrinfo(host, port, family, type, proto, flags):
E       socket.gaierror: [Errno -8] Servname not supported for ai_socktype

/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/socket.py:745: gaierror
_____________________________ test_getprotobyname ______________________________

    async def test_getprotobyname():
        # These are the constants used in IP header fields, so the numeric values
        # had *better* be stable across systems...
>       assert await tsocket.getprotobyname("udp") == 17

trio/tests/test_socket.py:733:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
trio/_socket.py:280: in getprotobyname
    _stdlib_socket.getprotobyname, name, cancellable=True
trio/_threads.py:399: in run_sync_in_worker_thread
    return await _core.wait_task_rescheduled(abort)
trio/_core/_traps.py:159: in wait_task_rescheduled
    return (await _async_yield(WaitTaskRescheduled(abort_func))).unwrap()
trio/_core/_result.py:119: in unwrap
    raise self.error
trio/_core/_result.py:33: in capture
    return Value(sync_fn(*args))
trio/_threads.py:361: in do_release_then_return_result
    return result.unwrap()
trio/_core/_result.py:119: in unwrap
    raise self.error
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

sync_fn = <built-in function getprotobyname>, args = ('udp',)

    @staticmethod
    def capture(sync_fn, *args):
        """Run ``sync_fn(*args)`` and capture the result.

            Returns:
              Either a :class:`Value` or :class:`Error` as appropriate.

            """
        try:
>           return Value(sync_fn(*args))
E           OSError: protocol not found

trio/_core/_result.py:33: OSError
=============== 3 failed, 419 passed, 5 skipped in 14.68 seconds ===============
builder for '/nix/store/s7r7xjgdwc1zzkpjlbd2zxpj5a08x6lj-python3.6-trio-0.4.0.drv' failed with exit code 1
error: build of '/nix/store/s7r7xjgdwc1zzkpjlbd2zxpj5a08x6lj-python3.6-trio-0.4.0.drv' failed
```
