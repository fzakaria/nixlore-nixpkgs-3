From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.livereload: 2.6.0 -> 2.6.1
Date: Wed, 22 May 2019 18:46:14 +0000
Message-ID: <61905.r240812096@nixpkgs.nixlore.dev>
In-Reply-To: <61905@nixpkgs.nixlore.dev>
References: <61905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61905#pullrequestreview-240812096
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

python37 fails due to importing abc from collections is deprecated

```$ nix build --no-link --keep-going --max-jobs 8 --option build-use-sandbox true -f /home/dev/.cache/nix-review/pr-61905/build.nix
builder for '/nix/store/l3hcj5s2jpqn4vd335rrvpf7xlypibf1-python3.7-livereload-2.6.1.drv' failed with exit code 1; last 10 log lines:
  E         Use -v to get the full diff

  tests/test_watcher.py:147: AssertionError
  =============================== warnings summary ===============================
  /nix/store/d0y61flv1dhqsm2bxlgwzjv05ih0in3z-python3.7-tornado-5.1/lib/python3.7/site-packages/tornado/httputil.py:107
    /nix/store/d0y61flv1dhqsm2bxlgwzjv05ih0in3z-python3.7-tornado-5.1/lib/python3.7/site-packages/tornado/httputil.py:107: DeprecationWarning: Using or importing the ABCs from 'collections' instead of from 'collections.abc' is deprecated, and in 3.8 it will stop working
      class HTTPHeaders(collections.MutableMapping):

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  ================ 1 failed, 4 passed, 1 warnings in 3.24 seconds ================
cannot build derivation '/nix/store/yig6cybjnq6nsh96hw3sa6dbmd11i5pp-env.drv': 1 dependencies couldn't be built
[3 built (1 failed), 9 copied (51.1 MiB), 8.0 MiB DL]
error: build of '/nix/store/yig6cybjnq6nsh96hw3sa6dbmd11i5pp-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/61905
1 package failed to build:
python37Packages.livereload
```
