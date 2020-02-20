From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.googletrans: init at 2.4.0
Date: Thu, 20 Feb 2020 05:17:25 +0000
Message-ID: <80430.rc381763827@nixpkgs.nixlore.dev>
In-Reply-To: <80430.patch.495300fe0b60@nixpkgs.nixlore.dev>
References: <80430@nixpkgs.nixlore.dev> <80430.patch.495300fe0b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80430#discussion_r381763827
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/googletrans/default.nix b/pkgs/development/python-modules/googletrans/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +  ];
> +
> +  doCheck = true;
> +  checkInputs = [ pytest coveralls ];

looks like no tests, please checkout from https://github.com/ssut/py-googletrans

```
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
Finished executing setuptoolsCheckPhase
pytestcachePhase
derivation '/nix/store/kd1waqmbiiks11rpfabg85w2nnn4wzw4-python2.7-googletrans-2.4.0.drv'
```
