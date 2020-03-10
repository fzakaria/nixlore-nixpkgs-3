From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.salmon-mail: 3.1.1 -> 3.2.0
Date: Tue, 10 Mar 2020 17:02:27 +0000
Message-ID: <82166.rc390469186@nixpkgs.nixlore.dev>
In-Reply-To: <82166.patch.ef8643038476@nixpkgs.nixlore.dev>
References: <82166@nixpkgs.nixlore.dev> <82166.patch.ef8643038476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82166#discussion_r390469186
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/salmon-mail/default.nix b/pkgs/development/python-modules/salmon-mail/default.nix
> @@ -1,22 +1,22 @@
> [...]
> +  checkInputs = [ jinja2 mock ];
> +  propagatedBuildInputs = [ chardet dnspython lmtpd python-daemon six click ];
>  
>    # The tests use salmon executable installed by salmon itself so we need to add
>    # that to PATH
>    checkPhase = ''
> -    PATH=$out/bin:$PATH nosetests .
> +    PATH=$out/bin:$PATH python setup.py test

getting some failures:
```
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/446ahn0w3b5b7dqh1245hc55pcfsxbvj-python3.7-salmon-mail-3.2.0.drv' failed with exit code 1; last 10 log lines:
    File "/build/salmon-mail-3.2.0/salmon/routing.py", line 503, in routing_wrapper
      next_state = func(message, *args, **kw)
  TypeError: END() got an unexpected keyword argument 'anything'

  ----------------------------------------------------------------------
  Ran 147 tests in 2.561s

  FAILED (errors=1)
  Test failed: <unittest.runner.TextTestResult run=147 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=147 errors=1 failures=0>
builder for '/nix/store/bl0xb0l6dmvkw46cq75dw5axzan75cxn-python3.8-salmon-mail-3.2.0.drv' failed with exit code 1; last 10 log lines:
    File "/build/salmon-mail-3.2.0/salmon/routing.py", line 503, in routing_wrapper
      next_state = func(message, *args, **kw)
  TypeError: END() got an unexpected keyword argument 'anything'

  ----------------------------------------------------------------------
  Ran 147 tests in 2.294s

  FAILED (errors=1)
  Test failed: <unittest.runner.TextTestResult run=147 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=147 errors=1 failures=0>
cannot build derivation '/nix/store/j798yif7088svypcji7mzqqywq71dyw4-env.drv': 2 dependencies couldn't be built
```
