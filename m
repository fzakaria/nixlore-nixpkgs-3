From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: add `plexauth`, `plexapi`, `plexwebsocket`
Date: Sun, 19 Jan 2020 21:56:56 +0000
Message-ID: <78011.rc368326074@nixpkgs.nixlore.dev>
In-Reply-To: <78011.patch.d4817077b7b1@nixpkgs.nixlore.dev>
References: <78011@nixpkgs.nixlore.dev> <78011.patch.d4817077b7b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78011#discussion_r368326074
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plexapi/default.nix b/pkgs/development/python-modules/plexapi/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = version;
> +    sha256 = "1rzy018zcsws56mcghnphhzwj650pwj7qg6nh9z1kjvgwwjfmghf";
> +  };
> +
> +  propagatedBuildInputs = [ requests tqdm websocket_client ];
> +
> +  doCheck = true;
> +  checkInputs = [ pytest pillow ];

or disable python2.7. I'm fine with either tbh
```suggestion
  checkInputs = [ pytest pillow ]
    ++ lib.optionals isPy27 [ mock ];
```
```
builder for '/nix/store/babalivzngycash5y3vk2xra333q9cv1-python2.7-PlexAPI-3.2.0.drv' failed with exit code 1; last 10 log lines:
      from mock import patch, MagicMock
  ImportError: No module named mock


  ----------------------------------------------------------------------
  Ran 7 tests in 0.000s

  FAILED (errors=7)
  Test failed: <unittest.runner.TextTestResult run=7 errors=7 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=7 errors=7 failures=0>
```
