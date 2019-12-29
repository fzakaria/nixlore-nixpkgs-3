From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Py3 adb shell
Date: Sun, 29 Dec 2019 20:59:00 +0000
Message-ID: <76260.rc361871865@nixpkgs.nixlore.dev>
In-Reply-To: <76260.patch.0779bcf9637d@nixpkgs.nixlore.dev>
References: <76260@nixpkgs.nixlore.dev> <76260.patch.0779bcf9637d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76260#discussion_r361871865
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/androidtv/default.nix b/pkgs/development/python-modules/androidtv/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "python-${pname}";
> +    rev = "v${version}";
> +    sha256 = "0kxwn1p35wsqppc3lynd854nb31ffwb0khsc15c67jnk11l1fj0c";
> +  };
> +
> +  propagatedBuildInputs = [ adb-shell pure-python-adb ];
> +
> +  checkInputs = [ pytest ];

```suggestion
  checkInputs = [
    pytest
  ] ++ lib.optionals isPy27 [ mock ];
```
```
builder for '/nix/store/5qp46c3inl43qn26rq02xr50f4j81yq3-python2.7-androidtv-0.0.37.drv' failed with exit code 2; last 10 log lines:
  E   ImportError: No module named mock
  _____________________ ERROR collecting tests/test_setup.py _____________________
  ImportError while importing test module '/build/source/tests/test_setup.py'.
  Hint: make sure your test modules/packages have valid Python names.
  Traceback:
  tests/test_setup.py:9: in <module>
      from mock import patch
  E   ImportError: No module named mock
```
