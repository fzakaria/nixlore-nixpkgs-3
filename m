From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Tue, 30 Oct 2018 13:16:28 +0000
Message-ID: <49158.rc229299804@nixpkgs.nixlore.dev>
In-Reply-To: <49158.rc229294899@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev> <49158.rc229294899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#discussion_r229299804
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp-remotes/default.nix b/pkgs/development/python-modules/aiohttp-remotes/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "43c3f7e1c5ba27f29fb4dbde5d43b900b5b5fc7e37bf7e35e6eaedabaec4a3fc";
> +  };
> +
> +  propagatedBuildInputs = [ aiohttp ];
> +
> +  # Tests not included in PyPI tarball.
> +  # https://github.com/aio-libs/aiohttp-remotes/pull/57
> +  doCheck = false;

48 tests fail like this:

```
file /private/var/folders/fr/ch_phzr9785fp_c4dkgh7cc80000gp/T/tmp.My4OXIGFwV/aiohttp_remotes-0.1.2/tests/test_x_forwarded.py, line 176
  async def test_x_forwarded_strict_too_many_for(test_client):
      async def handler(request):
          return web.Response()

      app = web.Application()
      app.router.add_get('/', handler)
      await _setup(app, XForwardedStrict([['127.0.0.1']]))
      cl = await test_client(app)
      resp = await cl.get('/',
                          headers={'X-Forwarded-For':
                                   '10.10.10.10, 11.11.11.11'})
      assert resp.status == 400
E       fixture 'test_client' not found
>       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, cov, doctest_namespace, monkeypatch, pytestconfig, record_property, record_xml_attribute, record_xml_property, recwarn, tmpdir, tmpdir_factory
>       use 'pytest --fixtures [testpath]' for help on them.
```

I suspect this was fixed by https://github.com/aio-libs/aiohttp-remotes/commit/cbaac2cad60be2ada2688a662cce40bbd6dd0dd0, which has not yet made it into a release.
