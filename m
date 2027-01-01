From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.fastmcp: 3.4.18 -> 4.1.8
Date: Fri, 01 Jan 2027 23:23:41 +0000
Message-ID: <563493.c8293488457@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493#issuecomment-8293488457
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me paste this here too: I still am getting this failure on Darwin, tried to build several times.
```
python3.14-fastmcp-4.1.8> =================================== FAILURES ===================================
python3.14-fastmcp-4.1.8> _________ TestFetchLatestVersion.test_fetch_invalid_proxy_environment __________
python3.14-fastmcp-4.1.8> [gw2] darwin -- Python 3.14.11 /nix/store/xbqiskk9nqbql6vjy53jdvvn04nda3ay-python3-3.14.11/bin/python3.14
python3.14-fastmcp-4.1.8>
python3.14-fastmcp-4.1.8> self = <tests.utilities.test_version_check.TestFetchLatestVersion object at 0x115caac40>
python3.14-fastmcp-4.1.8> monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x1174baf90>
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
`fastmcp_3` builds, this is only for `fastmcp` on Darwin. On Linux the both build.
