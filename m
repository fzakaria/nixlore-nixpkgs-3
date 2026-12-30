From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp: 3.4.7 -> 3.4.18
Date: Wed, 30 Dec 2026 14:27:57 +0000
Message-ID: <609134.c8224009961@nixpkgs.nixlore.dev>
In-Reply-To: <609134@nixpkgs.nixlore.dev>
References: <609134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609134#issuecomment-8224009961
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230142757.LFSY6jCAycfSd1SPI2-LxQip5MLlpXYj4B5z9R8hGMQ@z>

Traceback
<pre>`
python3.14-fastmcp-3.4.18> =================================== FAILURES ===================================
python3.14-fastmcp-3.4.18> _ TestSSEMessageEndpoint.test_rejects_unlisted_host_or_origin_for_open_session[headers0-421] _
python3.14-fastmcp-3.4.18> [gw4] darwin -- Python 3.14.11 /nix/store/xbqiskk9nqbql6vjy53jdvvn04nda3ay-python3-3.14.11/bin/python3.14
python3.14-fastmcp-3.4.18>
python3.14-fastmcp-3.4.18> self = <tests.server.http.test_sse_host_origin_protection.TestSSEMessageEndpoint object at 0x1128c4e10>
python3.14-fastmcp-3.4.18> protected_url = 'http://127.0.0.1:51867/sse'
python3.14-fastmcp-3.4.18> headers = {'host': 'other.example'}, expected_status = 421
python3.14-fastmcp-3.4.18>
python3.14-fastmcp-3.4.18>     @pytest.mark.parametrize(
python3.14-fastmcp-3.4.18>         ("headers", "expected_status"),
python3.14-fastmcp-3.4.18>         [
python3.14-fastmcp-3.4.18>             (OTHER_HOST, 421),
python3.14-fastmcp-3.4.18>             (OTHER_ORIGIN, 403),
python3.14-fastmcp-3.4.18>         ],
python3.14-fastmcp-3.4.18>     )
python3.14-fastmcp-3.4.18>     async def test_rejects_unlisted_host_or_origin_for_open_session(
python3.14-fastmcp-3.4.18>         self,
python3.14-fastmcp-3.4.18>         protected_url: str,
python3.14-fastmcp-3.4.18>         headers: dict[str, str],
python3.14-fastmcp-3.4.18>         expected_status: int,
python3.14-fastmcp-3.4.18>     ):
python3.14-fastmcp-3.4.18>         async with _sse_session(protected_url) as message_url:
python3.14-fastmcp-3.4.18>             status = await _post_status(message_url, headers)
python3.14-fastmcp-3.4.18>             default_status = await _post_status(message_url, {})
python3.14-fastmcp-3.4.18>
python3.14-fastmcp-3.4.18>         assert status == expected_status
python3.14-fastmcp-3.4.18> >       assert default_status == 202
python3.14-fastmcp-3.4.18> E       assert 404 == 202
python3.14-fastmcp-3.4.18>
python3.14-fastmcp-3.4.18> tests/server/http/test_sse_host_origin_protection.py:169: AssertionError
python3.14-fastmcp-3.4.18> ------------------------------ Captured log call -------------------------------
python3.14-fastmcp-3.4.18> WARNING  mcp.server.sse:sse.py:267 Could not find session for ID: d740f5d5-cb68-44f9-9eb2-c5b16798ec7c
python3.14-fastmcp-3.4.18> _ TestSSEMessageEndpoint.test_rejects_unlisted_host_or_origin_for_open_session[headers1-403] _
python3.14-fastmcp-3.4.18> [gw4] darwin -- Python 3.14.11 /nix/store/xbqiskk9nqbql6vjy53jdvvn04nda3ay-python3-3.14.11/bin/python3.14
python3.14-fastmcp-3.4.18>
python3.14-fastmcp-3.4.18> self = <tests.server.http.test_sse_host_origin_protection.TestSSEMessageEndpoint object at 0x1128c4f50>
python3.14-fastmcp-3.4.18> protected_url = 'http://127.0.0.1:51879/sse'
python3.14-fastmcp-3.4.18> headers = {'origin': 'https://other.example'}, expected_status = 403
python3.14-fastmcp-3.4.18>
python3.14-fastmcp-3.4.18>     @pytest.mark.parametrize(
python3.14-fastmcp-3.4.18>         ("headers", "expected_status"),
python3.14-fastmcp-3.4.18>         [
python3.14-fastmcp-3.4.18>             (OTHER_HOST, 421),
python3.14-fastmcp-3.4.18>             (OTHER_ORIGIN, 403),
python3.14-fastmcp-3.4.18>         ],
python3.14-fastmcp-3.4.18>     )
python3.14-fastmcp-3.4.18>     async def test_rejects_unlisted_host_or_origin_for_open_session(
python3.14-fastmcp-3.4.18>         self,
python3.14-fastmcp-3.4.18>         protected_url: str,
python3.14-fastmcp-3.4.18>         headers: dict[str, str],
python3.14-fastmcp-3.4.18>         expected_status: int,
python3.14-fastmcp-3.4.18>     ):
python3.14-fastmcp-3.4.18>         async with _sse_session(protected_url) as message_url:
python3.14-fastmcp-3.4.18>             status = await _post_status(message_url, headers)
python3.14-fastmcp-3.4.18>             default_status = await _post_status(message_url, {})
python3.14-fastmcp-3.4.18>
python3.14-fastmcp-3.4.18>         assert status == expected_status
python3.14-fastmcp-3.4.18> >       assert default_status == 202
python3.14-fastmcp-3.4.18> E       assert 404 == 202
python3.14-fastmcp-3.4.18>
python3.14-fastmcp-3.4.18> tests/server/http/test_sse_host_origin_protection.py:169: AssertionError
`</pre>

@Malix-Labs  ☝️
