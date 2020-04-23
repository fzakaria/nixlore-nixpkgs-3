From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Thu, 23 Apr 2020 18:47:33 +0000
Message-ID: <85810.rc414039497@nixpkgs.nixlore.dev>
In-Reply-To: <85810@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r414039497
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, fetchPypi
> +, lib
> +, pysha3
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "crytic-compile";
> +  version = "0.1.7";

```suggestion
  version = "0.1.7";
  disabled = isPy27;
```
```
builder for '/nix/store/sy4qn6ppj0ig0g279sxgw1022f9lzzdc-python2.7-crytic-compile-0.1.7.drv' failed with exit code 1; last 10 log lines:
  configuring
  no configure script, doing nothing
  building
  Executing setuptoolsBuildPhase
  Traceback (most recent call last):
    File "nix_run_setup", line 8, in <module>
      exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
    File "setup.py", line 16, in <module>
      long_description=open("README.md", encoding="utf8").read(),
  TypeError: 'encoding' is an invalid keyword argument for this function
```
