From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stups: init at 1.1.21
Date: Wed, 06 Nov 2019 19:05:20 +0000
Message-ID: <71389.rc343273228@nixpkgs.nixlore.dev>
In-Reply-To: <71389.r312670849@nixpkgs.nixlore.dev>
References: <71389@nixpkgs.nixlore.dev> <71389.r312670849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71389#discussion_r343273228
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stups-zign/fix_tests.patch b/pkgs/development/python-modules/stups-zign/fix_tests.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/tests/test_api.py
> ++++ b/tests/test_api.py
> +@@ -31,7 +31,7 @@ def test_get_new_token_server_error(monkeypatch):
> +     with pytest.raises(zign.api.ServerError) as excinfo:
> +         zign.api.get_new_token('myrealm', ['myscope'], 'myuser', 'mypass', 'http://example.org')
> + 
> +-    assert 'Server error: Token Service returned HTTP status 500' in str(excinfo)
> ++    assert 'Server error: Token Service returned HTTP status 500' in str(excinfo.value)

this should be upstreamed. I would make a PR, "Enable pytest5 compatibility", then just use fetchpatch to then fetch your commit diff. Then we can remove the patch when they bump the version :)
