From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant doesn't build on master/unstable channels
Date: Mon, 12 Aug 2019 06:10:43 +0000
Message-ID: <66510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66510
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Home-assistant doesn't build on master or unstable channels.

**To Reproduce**
Steps to reproduce the behavior:
1. clone master
2. nix-build -A home-assistant
3. see it fail

**Expected behavior**
Build the package.

**Additional context**
I did a bit of git bisecting on this and came the conclusion that 3f19225e6f872585c051df9de85be1ae2248382f broke home-assistant.

The build failure is on the last test, which happens to be the yaml test:
```
tests/util/test_unit_system.py ................                          [ 96%]
tests/util/test_volume.py .....                                          [ 96%]
tests/util/test_yaml.py ..............................                   [100%]

=================================== FAILURES ===================================
_____________________ test_async_handler_loop_log[pyloop] ______________________

loop = <_UnixSelectorEventLoop running=False closed=False debug=False>

    @asyncio.coroutine
    def test_async_handler_loop_log(loop):
        """Test the logging sensitive data filter."""
        loop._thread_ident = threading.get_ident()

        queue = asyncio.Queue(loop=loop)
        base_handler = logging.handlers.QueueHandler(queue)
        handler = logging_util.AsyncHandler(loop, base_handler)

        # Test passthrough props and noop functions
        assert handler.createLock() is None
        assert handler.acquire() is None
        assert handler.release() is None
        assert handler.formatter is base_handler.formatter
        assert handler.name is base_handler.get_name()
        handler.name = 'mock_name'
        assert base_handler.get_name() == 'mock_name'

        log_record = logging.makeLogRecord({'msg': "Test Log Record"})
        handler.emit(log_record)
        yield from handler.async_close(True)
>       assert queue.get_nowait() == log_record
E       assert <LogRecord: None, None, , 0, "Test Log Record"> == <LogRecord: None, None, , 0, "Test Log Record">
E        +  where <LogRecord: None, None, , 0, "Test Log Record"> = <bound method Queue.get_nowait of <Queue at 0x7ffff3005790 maxsize=0 tasks=1>>()
E        +    where <bound method Queue.get_nowait of <Queue at 0x7ffff3005790 maxsize=0 tasks=1>> = <Queue at 0x7ffff3005790 maxsize=0 tasks=1>.get_nowait

tests/util/test_logging.py:43: AssertionError
---------------------------- Captured stderr setup -----------------------------
DEBUG:asyncio:Using selector: EpollSelector
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:53 Using selector: EpollSelector
____________________ test_async_handler_thread_log[pyloop] _____________________

loop = <_UnixSelectorEventLoop running=False closed=False debug=False>

    @asyncio.coroutine
    def test_async_handler_thread_log(loop):
        """Test the logging sensitive data filter."""
        loop._thread_ident = threading.get_ident()

        queue = asyncio.Queue(loop=loop)
        base_handler = logging.handlers.QueueHandler(queue)
        handler = logging_util.AsyncHandler(loop, base_handler)

        log_record = logging.makeLogRecord({'msg': "Test Log Record"})

        def add_log():
            """Emit a mock log."""
            handler.emit(log_record)
            handler.close()

        yield from loop.run_in_executor(None, add_log)
        yield from handler.async_close(True)

>       assert queue.get_nowait() == log_record
E       assert <LogRecord: None, None, , 0, "Test Log Record"> == <LogRecord: None, None, , 0, "Test Log Record">
E        +  where <LogRecord: None, None, , 0, "Test Log Record"> = <bound method Queue.get_nowait of <Queue at 0x7ffff3071590 maxsize=0 tasks=1>>()
E        +    where <bound method Queue.get_nowait of <Queue at 0x7ffff3071590 maxsize=0 tasks=1>> = <Queue at 0x7ffff3071590 maxsize=0 tasks=1>.get_nowait

tests/util/test_logging.py:66: AssertionError
---------------------------- Captured stderr setup -----------------------------
DEBUG:asyncio:Using selector: EpollSelector
------------------------------ Captured log setup ------------------------------
DEBUG    asyncio:selector_events.py:53 Using selector: EpollSelector
============= 2 failed, 941 passed, 1 deselected in 37.54 seconds ==============
builder for '/nix/store/hy57m11jgza37n70h60lw56jlbc5l8yj-homeassistant-0.93.2.drv' failed with exit code 1
error: build of '/nix/store/hy57m11jgza37n70h60lw56jlbc5l8yj-homeassistant-0.93.2.drv' failed
```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.63, NixOS, 19.09pre187507.525eaf407d4 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"home-manager, nixos-19.09pre187507.525eaf407d4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: home-assistant
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66510
