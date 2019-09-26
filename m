From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-trezor: 0.11.4 -> 0.11.5
Date: Thu, 26 Sep 2019 16:14:17 +0000
Message-ID: <69545.rc328703763@nixpkgs.nixlore.dev>
In-Reply-To: <69545.patch.b0193e6c01c1@nixpkgs.nixlore.dev>
References: <69545@nixpkgs.nixlore.dev> <69545.patch.b0193e6c01c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69545#discussion_r328703763
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trezor/default.nix b/pkgs/development/python-modules/trezor/default.nix
> @@ -33,7 +33,7 @@ buildPythonPackage rec {
>    # disable test_tx_api.py as it requires being online
>    checkPhase = ''
>      runHook preCheck
> -    ${python.interpreter} -m pytest --pyargs trezorlib.tests.unit_tests --ignore trezorlib/tests/unit_tests/test_tx_api.py
> +    ${python.interpreter} -m pytest --pyargs tests --ignore tests/test_tx_api.py

if you want to, doesn't really matter :)
```suggestion
     pytest --pyargs tests --ignore tests/test_tx_api.py
```
