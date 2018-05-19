From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynmea2: init at 1.12.0
Date: Sat, 19 May 2018 09:50:00 +0000
Message-ID: <40757.rc189430371@nixpkgs.nixlore.dev>
In-Reply-To: <40757.rc189429794@nixpkgs.nixlore.dev>
References: <40757@nixpkgs.nixlore.dev> <40757.rc189429794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40757#discussion_r189430371
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynmea2/default.nix b/pkgs/development/python-modules/pynmea2/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "185wxn8gag9whxmysspbh8s7wn3sh1glgf508w2zzwi4lklryl7i";
> +  };
> +
> +  # Tests are failing for Python 3 because the version is missing.

I'm not quite sure, but the test fails with
```
_version (unittest.loader._FailedTest) ... ERROR

======================================================================
ERROR: _version (unittest.loader._FailedTest)
----------------------------------------------------------------------
AttributeError: module 'pynmea2' has no attribute '_version'

----------------------------------------------------------------------
```
