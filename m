From: "hensoko" <hensoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.glocaltokens: 0.7.3 -> 2.0.0
Date: Tue, 15 Dec 2026 17:21:30 +0000
Message-ID: <594930.rc4933681812@nixpkgs.nixlore.dev>
In-Reply-To: <594930.rc4746379231@nixpkgs.nixlore.dev>
References: <594930@nixpkgs.nixlore.dev> <594930.rc4746379231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594930#discussion_r4933681812
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215172130.k4jLGPgPAXeYZcNouGX3ozBTjAD3G_5V7SokVVpcP94@z>

> diff --git a/pkgs/development/python-modules/glocaltokens/default.nix b/pkgs/development/python-modules/glocaltokens/default.nix
> @@ -8,62 +8,65 @@
> [...]
> +  trustme,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "glocaltokens";
> -  version = "0.7.6";
> +  version = "2.0.0";

I tried that but am getting issues during build as some tests fail (connection reset), my intention is to first update to 2.0.0 to have a more recent version in nixpkgs, then move on to fix the issues with 2.1.1.
```
=================================== FAILURES ===================================
____________ TLSTests.test_system_and_requests_roots_remain_trusted ____________

self = <aiohttp.connector.TCPConnector object at 0x7ffff27c9810>
addr_infos = []
req = <aiohttp.client_reqrep.ClientRequest object at 0x7ffff27ca210>
timeout = ClientTimeout(total=10, connect=None, sock_read=None, sock_connect=None, ceil_threshold=5)
client_error = <class 'aiohttp.client_exceptions.ClientConnectorError'>
args = (functools.partial(<class 'aiohttp.client_proto.ResponseHandler'>, loop=<_UnixSelectorEventLoop running=False closed=True debug=True>),)
kwargs = {'ssl': <gpsoauth.SSLContext object at 0x7ffff2918120>, 'server_hostname': '127.0.0.1'}

    async def _wrap_create_connection(
        self,
        *args: Any,
        addr_infos: list[AddrInfoType],
        req: ClientRequest,
        timeout: "ClientTimeout",
        client_error: type[Exception] = ClientConnectorError,
        **kwargs: Any,
    ) -> tuple[asyncio.Transport, ResponseHandler]:
        try:
            async with ceil_timeout(
                timeout.sock_connect, ceil_threshold=timeout.ceil_threshold
            ):
                sock = await aiohappyeyeballs.start_connection(
                    addr_infos=addr_infos,
                    local_addr_infos=self._local_addr_infos,
                    happy_eyeballs_delay=self._happy_eyeballs_delay,
                    interleave=self._interleave,
                    loop=self._loop,
                    socket_factory=self._socket_factory,
                )
                # Add ssl_shutdown_timeout for Python 3.11+ when SSL is used
                if (
                    kwargs.get("ssl")
                    and self._ssl_shutdown_timeout
                    and sys.version_info >= (3, 11)
                ):
                    kwargs["ssl_shutdown_timeout"] = self._ssl_shutdown_timeout
>               return await self._loop.create_connection(*args, **kwargs, sock=sock)
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

/nix/store/6y7bm5h64wd36p48xf3qk4xl72qj190w-python3.14-aiohttp-3.14.5/lib/python3.14/site-packages/aiohttp/connector.py:1337:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/asyncio/base_events.py:1199: in create_connection
    transport, protocol = await self._create_connection_transport(
/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/asyncio/base_events.py:1237: in _create_connection_transport
    await waiter
/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/asyncio/sslproto.py:581: in _on_handshake_complete
    raise handshake_exc
/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/asyncio/sslproto.py:563: in _do_handshake
    self._sslobj.do_handshake()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <ssl.SSLObject object at 0x7ffff29145f0>

    def do_handshake(self):
        """Start the SSL/TLS handshake."""
>       self._sslobj.do_handshake()
E       ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:1085)

/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/ssl.py:969: SSLCertVerificationError

The above exception was the direct cause of the following exception:

self = <tests.test_client_async.TLSTests testMethod=test_system_and_requests_roots_remain_trusted>

    async def test_system_and_requests_roots_remain_trusted(self) -> None:
        """Both trust sources work across requests without rebuilding the context."""
        system_google, system_ca = await self.https_google()
        bundle_google, bundle_ca = await self.https_google()
        with (
            system_ca.cert_pem.tempfile() as system_bundle,
            bundle_ca.cert_pem.tempfile() as requests_bundle,
            TemporaryDirectory() as empty_ca_directory,
            patch.dict(
                os.environ,
                {
                    "SSL_CERT_FILE": system_bundle,
                    "SSL_CERT_DIR": empty_ca_directory,
                    "REQUESTS_CA_BUNDLE": requests_bundle,
                },
            ),
        ):
            context = _google_ssl_context()
        session = await self.unchecked_session()
        with (
            patch("glocaltokens.client._GOOGLE_SSL_CONTEXT", context),
            patch(
                "gpsoauth.create_ssl_context", side_effect=AssertionError("CA reload")
            ),
        ):
            for google in (system_google, bundle_google):
                master_token = faker.master_token()
                google.queue("/auth", text(f"Token={master_token}\n"))
                client = GLocalAuthenticationTokens(
                    oauth_token="oauth2_4/invented", session=session
                )
                with patch("gpsoauth.AUTH_URL", google.url("/auth")):
>                   assert await client.async_get_master_token() == master_token
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_client_async.py:875:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
glocaltokens/client.py:497: in async_get_master_token
    res = await self._async_auth_request(data)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
glocaltokens/client.py:683: in _async_auth_request
    session.post(
/nix/store/6y7bm5h64wd36p48xf3qk4xl72qj190w-python3.14-aiohttp-3.14.5/lib/python3.14/site-packages/aiohttp/client.py:1756: in __aenter__
    self._resp: _RetType_co = await self._coro
                              ^^^^^^^^^^^^^^^^
/nix/store/6y7bm5h64wd36p48xf3qk4xl72qj190w-python3.14-aiohttp-3.14.5/lib/python3.14/site-packages/aiohttp/client.py:900: in _request
    resp = await handler(req)
           ^^^^^^^^^^^^^^^^^^
/nix/store/6y7bm5h64wd36p48xf3qk4xl72qj190w-python3.14-aiohttp-3.14.5/lib/python3.14/site-packages/aiohttp/client.py:854: in _connect_and_send_request
    conn = await self._connector.connect(
/nix/store/6y7bm5h64wd36p48xf3qk4xl72qj190w-python3.14-aiohttp-3.14.5/lib/python3.14/site-packages/aiohttp/connector.py:665: in connect
    proto = await self._create_connection(req, traces, timeout)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/6y7bm5h64wd36p48xf3qk4xl72qj190w-python3.14-aiohttp-3.14.5/lib/python3.14/site-packages/aiohttp/connector.py:1263: in _create_connection
    _, proto = await self._create_direct_connection(req, traces, timeout)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/6y7bm5h64wd36p48xf3qk4xl72qj190w-python3.14-aiohttp-3.14.5/lib/python3.14/site-packages/aiohttp/connector.py:1641: in _create_direct_connection
    raise last_exc
/nix/store/6y7bm5h64wd36p48xf3qk4xl72qj190w-python3.14-aiohttp-3.14.5/lib/python3.14/site-packages/aiohttp/connector.py:1610: in _create_direct_connection
    transp, proto = await self._wrap_create_connection(
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <aiohttp.connector.TCPConnector object at 0x7ffff27c9810>
addr_infos = []
req = <aiohttp.client_reqrep.ClientRequest object at 0x7ffff27ca210>
timeout = ClientTimeout(total=10, connect=None, sock_read=None, sock_connect=None, ceil_threshold=5)
client_error = <class 'aiohttp.client_exceptions.ClientConnectorError'>
args = (functools.partial(<class 'aiohttp.client_proto.ResponseHandler'>, loop=<_UnixSelectorEventLoop running=False closed=True debug=True>),)
kwargs = {'ssl': <gpsoauth.SSLContext object at 0x7ffff2918120>, 'server_hostname': '127.0.0.1'}

    async def _wrap_create_connection(
        self,
        *args: Any,
        addr_infos: list[AddrInfoType],
        req: ClientRequest,
        timeout: "ClientTimeout",
        client_error: type[Exception] = ClientConnectorError,
        **kwargs: Any,
    ) -> tuple[asyncio.Transport, ResponseHandler]:
        try:
            async with ceil_timeout(
                timeout.sock_connect, ceil_threshold=timeout.ceil_threshold
            ):
                sock = await aiohappyeyeballs.start_connection(
                    addr_infos=addr_infos,
                    local_addr_infos=self._local_addr_infos,
                    happy_eyeballs_delay=self._happy_eyeballs_delay,
                    interleave=self._interleave,
                    loop=self._loop,
                    socket_factory=self._socket_factory,
                )
                # Add ssl_shutdown_timeout for Python 3.11+ when SSL is used
                if (
                    kwargs.get("ssl")
                    and self._ssl_shutdown_timeout
                    and sys.version_info >= (3, 11)
                ):
                    kwargs["ssl_shutdown_timeout"] = self._ssl_shutdown_timeout
                return await self._loop.create_connection(*args, **kwargs, sock=sock)
        except cert_errors as exc:
>           raise ClientConnectorCertificateError(req.connection_key, exc) from exc
E           aiohttp.client_exceptions.ClientConnectorCertificateError: Cannot connect to host 127.0.0.1:37015 ssl:True [SSLCertVerificationError: (1, '[SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:1085)')]

/nix/store/6y7bm5h64wd36p48xf3qk4xl72qj190w-python3.14-aiohttp-3.14.5/lib/python3.14/site-packages/aiohttp/connector.py:1339: ClientConnectorCertificateError
------------------------------ Captured log call -------------------------------
ERROR    asyncio:base_events.py:1893 Error on transport creation for incoming connection
handle_traceback: Handle created at (most recent call last):
  File "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/asyncio/base_events.py", line 2056, in _run_once
    handle._run()
  File "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/asyncio/events.py", line 94, in _run
    self._context.run(self._callback, *self._args)
  File "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/asyncio/selector_events.py", line 968, in _read_ready
    self._read_ready_cb()
  File "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/asyncio/selector_events.py", line 996, in _read_ready__get_buffer
    self._read_ready__on_eof()
  File "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/asyncio/selector_events.py", line 1037, in _read_ready__on_eof
    keep_open = self._protocol.eof_received()
  File "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/asyncio/sslproto.py", line 467, in eof_received
    self._on_handshake_complete(ConnectionResetError)
  File "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/asyncio/sslproto.py", line 592, in _on_handshake_complete
    self._wakeup_waiter(exc)
  File "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/asyncio/sslproto.py", line 369, in _wakeup_waiter
    self._waiter.set_exception(exc)
protocol: <RequestHandler disconnected>
transport: <asyncio.sslproto._SSLProtocolTransport object at 0x7ffff29c86d0>
Traceback (most recent call last):
  File "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/asyncio/selector_events.py", line 239, in _accept_connection2
    await waiter
  File "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/asyncio/sslproto.py", line 581, in _on_handshake_complete
    raise handshake_exc
ConnectionResetError
=========================== short test summary info ============================
FAILED tests/test_client_async.py::TLSTests::test_system_and_requests_roots_remain_trusted - aiohttp.client_exceptions.ClientConnectorCertificateError: Cannot connect t...
======================== 1 failed, 161 passed in 13.36s ========================
```
