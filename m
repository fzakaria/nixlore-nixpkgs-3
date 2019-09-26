From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-trezor: 0.11.4 -> 0.11.5
Date: Thu, 26 Sep 2019 17:07:32 +0000
Message-ID: <69545.rc328727153@nixpkgs.nixlore.dev>
In-Reply-To: <69545.rc328703763@nixpkgs.nixlore.dev>
References: <69545@nixpkgs.nixlore.dev> <69545.rc328703763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69545#discussion_r328727153
X-GitHub-Login: 1000101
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

Thanks!
