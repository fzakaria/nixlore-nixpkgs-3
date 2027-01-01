From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp: disable broken test on Darwin
Date: Fri, 01 Jan 2027 23:08:53 +0000
Message-ID: <609804.c8293217040@nixpkgs.nixlore.dev>
In-Reply-To: <609804@nixpkgs.nixlore.dev>
References: <609804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609804#issuecomment-8293217040
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, `python3Packages.fastmcp_3` builds on Darwin now, but `python3Packages.fastmcp` (v4) still failed, although with a different error.
```
python3.14-fastmcp-4.1.8> =================================== FAILURES ===================================
python3.14-fastmcp-4.1.8> _________ TestFetchLatestVersion.test_fetch_invalid_proxy_environment __________
python3.14-fastmcp-4.1.8> [gw0] darwin -- Python 3.14.11 /nix/store/xbqiskk9nqbql6vjy53jdvvn04nda3ay-python3-3.14.11/bin/python3.14
python3.14-fastmcp-4.1.8>
python3.14-fastmcp-4.1.8> self = <tests.utilities.test_version_check.TestFetchLatestVersion object at 0x117884c30>
python3.14-fastmcp-4.1.8> monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x119244280>
python3.14-fastmcp-4.1.8>
python3.14-fastmcp-4.1.8>     def test_fetch_invalid_proxy_environment(self, monkeypatch: pytest.MonkeyPatch):
python3.14-fastmcp-4.1.8>         """A proxy setting the HTTP client can't parse returns None (#5638)."""
python3.14-fastmcp-4.1.8>         for key in (
python3.14-fastmcp-4.1.8>             "HTTP_PROXY",
python3.14-fastmcp-4.1.8>             "HTTPS_PROXY",
python3.14-fastmcp-4.1.8>             "ALL_PROXY",
python3.14-fastmcp-4.1.8>             "http_proxy",
python3.14-fastmcp-4.1.8>             "https_proxy",
python3.14-fastmcp-4.1.8>             "all_proxy",
python3.14-fastmcp-4.1.8>         ):
python3.14-fastmcp-4.1.8>             monkeypatch.delenv(key, raising=False)
python3.14-fastmcp-4.1.8>         monkeypatch.setenv("NO_PROXY", "[::1]")
python3.14-fastmcp-4.1.8>         monkeypatch.setenv("no_proxy", "[::1]")
python3.14-fastmcp-4.1.8>
python3.14-fastmcp-4.1.8> >       assert _fetch_latest_version() is None
python3.14-fastmcp-4.1.8> E       AssertionError: assert '4.2.12' is None
python3.14-fastmcp-4.1.8> E        +  where '4.2.12' = _fetch_latest_version()
python3.14-fastmcp-4.1.8>
python3.14-fastmcp-4.1.8> tests/utilities/test_version_check.py:148: AssertionError
python3.14-fastmcp-4.1.8> =============================== warnings summary ===============================
```
So apparently this is no longer required.
