From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wfuzz: init at 2.4.2
Date: Fri, 20 Dec 2019 00:02:31 +0000
Message-ID: <76058.rc360176187@nixpkgs.nixlore.dev>
In-Reply-To: <76058.patch.b20fb659c248@nixpkgs.nixlore.dev>
References: <76058@nixpkgs.nixlore.dev> <76058.patch.b20fb659c248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76058#discussion_r360176187
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  propagatedBuildInputs = [
> +    chardet
> +    future
> +    pycurl
> +    six
> +  ];
> +
> +  checkInputs = [ netaddr pytest ];

```suggestion
  checkInputs = [ netaddr pytest ] ++ lib.optionals isPy27 [ mock ];
```
```
builder for '/nix/store/j8q75r0dj8zy8xm4dbzwpqfhz2lbza7j-python2.7-wfuzz-2.4.2.drv' failed with exit code 2; last 10 log lines:
  E   ImportError: No module named mock
  ______________________ ERROR collecting tests/test_api.py ______________________
  ImportError while importing test module '/build/source/tests/test_api.py'.
  Hint: make sure your test modules/packages have valid Python names.
  Traceback:
  tests/test_api.py:17: in <module>
      import mock
  E   ImportError: No module named mock
  !!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
  =========================== 2 error in 0.26 seconds ============================
cannot build derivation '/nix/store/p3fgr9dnyar6a2vhpdq7vnhvd225651k-env.drv': 1 dependencies couldn't be built
[3 built (1 failed), 2 copied (1.5 MiB), 1.5 MiB DL]
error: build of '/nix/store/p3fgr9dnyar6a2vhpdq7vnhvd225651k-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/76058
1 package failed to build:
python27Packages.wfuzz
```
