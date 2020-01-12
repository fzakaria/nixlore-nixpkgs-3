From: "flyfloh" <flyfloh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-miio: init at 0.4.8
Date: Sun, 12 Jan 2020 14:29:03 +0000
Message-ID: <77113.rc365586755@nixpkgs.nixlore.dev>
In-Reply-To: <77113.rc363475467@nixpkgs.nixlore.dev>
References: <77113@nixpkgs.nixlore.dev> <77113.rc363475467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77113#discussion_r365586755
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-miio/default.nix b/pkgs/development/python-modules/python-miio/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "19423b3386b23d2e0fc94a8f6a358bcfbb44eed05376e33fd434d26d168bd18c";
> +  };
> +
> +  propagatedBuildInputs = [ appdirs click construct cryptography zeroconf attrs pytz tqdm netifaces ];
> +

Somehow I forgot to push that line. Sorry about that. With `pytest` added the test unfortunately still fail:
```
======================================================================
FAIL: test_set_scene (miio.tests.test_yeelight.TestYeelight)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/python-miio-0.4.8/miio/tests/test_yeelight.py", line 220, in test_set_scene
    self.fail()
AssertionError: None

----------------------------------------------------------------------
Ran 322 tests in 0.137s

FAILED (failures=17, errors=331)
Test failed: <unittest.runner.TextTestResult run=322 errors=331 failures=17>
error: Test failed: <unittest.runner.TextTestResult run=322 errors=331 failures=17>
```
