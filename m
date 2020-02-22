From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scan-build: init at 2.0.18
Date: Sat, 22 Feb 2020 23:55:31 +0000
Message-ID: <80374.rc382950829@nixpkgs.nixlore.dev>
In-Reply-To: <80374.rc381793690@nixpkgs.nixlore.dev>
References: <80374@nixpkgs.nixlore.dev> <80374.rc381793690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80374#discussion_r382950829
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scan-build/default.nix b/pkgs/development/python-modules/scan-build/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "rizsotto";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1fpmpg41314qwy6prwknh0hkclcqc1lm7lbmh4r8scsfzs3zch6b";
> +  };
> +
> +  checkInputs = [ nose ];
> +  checkPhase = "nosetests tests/unit";

I disabled two tests, the 'sip' test is still failing:
```
builder for '/nix/store/5srpjrm27mfscprqxipgf07f64pd1rsy-python3.8-scan-build-2.0.18.drv' failed with exit code 1; last 10 log lines:
      self.assertTrue(sut.is_preload_disabled(osx))
  AssertionError: False is not true
  -------------------- >> begin captured logging << --------------------
  root: DEBUG: exec command ['csrutil', 'status'] in /build/source
  --------------------- >> end captured logging << ---------------------

  ----------------------------------------------------------------------
  Ran 74 tests in 0.676s

  FAILED (SKIP=7, failures=1)
builder for '/nix/store/1lh6pv3c46knrm0pscqzvabd8yc9pkl3-python3.7-scan-build-2.0.18.drv' failed with exit code 1; last 10 log lines:
      self.assertTrue(sut.is_preload_disabled(osx))
  AssertionError: False is not true
  -------------------- >> begin captured logging << --------------------
  root: DEBUG: exec command ['csrutil', 'status'] in /build/source
  --------------------- >> end captured logging << ---------------------

  ----------------------------------------------------------------------
  Ran 74 tests in 0.696s

  FAILED (SKIP=7, failures=1)
cannot build derivation '/nix/store/i2h96aq1cqbhffdm8pwvmrhcc8v1jmz9-env.drv': 2 dependencies couldn't be built
[1 built (2 failed), 6 copied (843.8 MiB), 138.0 MiB DL]
error: build of '/nix/store/i2h96aq1cqbhffdm8pwvmrhcc8v1jmz9-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/80374
2 package failed to build:
python37Packages.scan-build python38Packages.scan-build
```
