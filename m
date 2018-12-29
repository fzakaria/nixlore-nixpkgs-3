From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyarrow build failures on darwin: PermissionError when test suite opens sockets
Date: Sat, 29 Dec 2018 15:52:38 +0000
Message-ID: <53044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53044
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
=================================== FAILURES ===================================
_________________________ test_socket_simple_roundtrip _________________________

socket_fixture = <tests.test_ipc.SocketStreamFixture object at 0x11ff56cc0>

    def test_socket_simple_roundtrip(socket_fixture):
>       socket_fixture.start_server(do_read_all=False)

pyarrow/tests/test_ipc.py:447:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pyarrow/tests/test_ipc.py:420: in start_server
    port = self._server.init(do_read_all)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <StreamReaderServer(Thread-4, initial)>, do_read_all = False

    def init(self, do_read_all):
        self._sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
>       self._sock.bind(('127.0.0.1', 0))
E       PermissionError: [Errno 1] Operation not permitted

pyarrow/tests/test_ipc.py:383: PermissionError
_____________________________ test_socket_read_all _____________________________

socket_fixture = <tests.test_ipc.SocketStreamFixture object at 0x11fec3cf8>

    def test_socket_read_all(socket_fixture):
>       socket_fixture.start_server(do_read_all=True)

pyarrow/tests/test_ipc.py:458:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pyarrow/tests/test_ipc.py:420: in start_server
    port = self._server.init(do_read_all)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <StreamReaderServer(Thread-5, initial)>, do_read_all = True

    def init(self, do_read_all):
        self._sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
>       self._sock.bind(('127.0.0.1', 0))
E       PermissionError: [Errno 1] Operation not permitted

pyarrow/tests/test_ipc.py:383: PermissionError
```
CC: @veprbl

Should we be patching the upstream source to raise `unittest.SkipTest` when this exception is seen? Treating it as an issue in sandboxing/permissions? Something else?

### Steps to reproduce

Seen with n5bdaivnbfikjmxlv072piiggz4dy4c4-python3.7-pyarrow-0.11.0.drv, as generated with `nix-build --check -A python37Packages.pyarrow` on nixpkgs bd98a3d770ef16b5aca2e1aff8faac1e8d7f0284, on darwin, configured as described below (single-user, sandbox off).

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.1`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(cduffy): `"darwin, nixpkgs-18.09pre153110.b7162eb5c4c"`
 - channels(root): `"nixpkgs-18.09pre150352.7c826371c49"`
 - nixpkgs: `/Users/cduffy/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53044
